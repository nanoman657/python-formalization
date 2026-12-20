import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17h): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17h

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17h_Lib_gzip_py_GzipFile__init_write_code : Code :=
{
  name := "_init_write"
  qualname := "GzipFile._init_write"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.bytes []]
  names := #["name", "zlib", "crc32", "crc", "size", "offset"]
  localsplusnames := #["self", "filename"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_gzip_py_GzipFile__init_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_gzip_py_GzipFile__init_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt7 rt8 rt9 rt10 : Rt) (arg1 arg0 g2 a5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_gzip_py_GzipFile__init_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "zlib" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "crc32" (rt3) = .ok a5 rt4) →
    (methodParts (a5) (rt4) = .ok none (rt4)) →
    (isFunction (a5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (a5) (withSelf (.null) [.bytes []]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "crc" (call6) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "size" (Val.int 0) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "offset" (Val.int 0) (rt9) = .ok () rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17h_Lib_gzip_py_GzipFile__init_write_wp : w17h_Lib_gzip_py_GzipFile__init_write_spec := by
  unfold w17h_Lib_gzip_py_GzipFile__init_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_gzip_py_GzipFile__close_code : Code :=
{
  name := "_close"
  qualname := "GzipFile._close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["fileobj", "myfileobj", "close"]
  localsplusnames := #["self", "myfileobj"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_gzip_py_GzipFile__close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_gzip_py_GzipFile__close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "fileobj" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg0 a3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_gzip_py_GzipFile__close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "fileobj" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "myfileobj" (rt1) = .ok a3 rt2) →
    (1 < f.fast.size) →
    (a3 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt9 : Rt) (arg0 a3 m6 self7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_gzip_py_GzipFile__close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "fileobj" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "myfileobj" (rt1) = .ok a3 rt2) →
    (1 < f.fast.size) →
    (a3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "myfileobj" (.none) (rt2) = .ok () rt4) →
    (∀ ctx, om.getMethod ctx (a3) "close" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17h_Lib_gzip_py_GzipFile__close_wp : w17h_Lib_gzip_py_GzipFile__close_spec := by
  unfold w17h_Lib_gzip_py_GzipFile__close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_gzip_py__GzipReader__rewind_code : Code :=
{
  name := "_rewind"
  qualname := "_GzipReader._rewind"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.bool true]
  names := #["super", "_rewind", "_new_member"]
  localsplusnames := #["self", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_gzip_py__GzipReader__rewind_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_gzip_py__GzipReader__rewind_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 call11 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_gzip_py__GzipReader__rewind_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "_rewind" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_new_member" (.bool true) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17h_Lib_gzip_py__GzipReader__rewind_wp : w17h_Lib_gzip_py__GzipReader__rewind_spec := by
  unfold w17h_Lib_gzip_py__GzipReader__rewind_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_bz2_py_BZ2File___init___code (k_10 : Val) (k_11 : Val) (k_12 : Val) (k_13 : Val) (k_14 : Val) : Code :=
{
  name := "__init__"
  qualname := "BZ2File.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Open a bzip2-compressed file.\n\nIf filename is a str, bytes, or PathLike object, it gives the\nname of the file to be opened. Otherwise, it should be a file\nobject, which will be used to read or write the compressed data.\n\nmode can be 'r' for reading (default), 'w' for (over)writing,\n'x' for creating exclusively, or 'a' for appending. These can\nequivalently be given as 'rb', 'wb', 'xb', and 'ab'.\n\nIf mode is 'w', 'x' or 'a', compresslevel can be a number between 1\nand 9 specifying the level of compression: 1 produces the least\ncompression, and 9 (default) produces the most compression.\n\nIf mode is 'r', the input file may be the concatenation of\nmultiple compressed streams.\n", .str "compresslevel must be between 1 and 9", .str "rb", .str "wb", .str "xb", .str "ab", .str "Invalid mode: ", .str "read", .str "write", .str "filename must be a str, bytes, file or PathLike object", k_10, k_11, k_12, k_13, k_14]
  names := #["_fp", "_closefp", "_mode", "ValueError", "_MODE_READ", "_MODE_WRITE", "BZ2Compressor", "_compressor", "isinstance", "str", "bytes", "os", "PathLike", "_builtin_open", "hasattr", "TypeError", "_streams", "DecompressReader", "BZ2Decompressor", "OSError", "io", "BufferedReader", "_buffer", "_pos"]
  localsplusnames := #["self", "filename", "mode", "compresslevel", "mode_code", "raw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 9 }, { op := .COMPARE_OP, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 11 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 111 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 12 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 79 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 13 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 47 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 14 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 15 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 60 }, { op := .LOAD_GLOBAL, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 11 }, { op := .LOAD_GLOBAL, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 73 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_bz2_py_BZ2File___init___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_10 k_11 k_12 k_13 k_14 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File___init___code k_10 k_11 k_12 k_13 k_14) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w17h_Lib_bz2_py_BZ2File___init___wp : w17h_Lib_bz2_py_BZ2File___init___spec := by
  unfold w17h_Lib_bz2_py_BZ2File___init___spec
  intros
  bytecode_wp


def w17h_Lib_bz2_py_BZ2File_readline_code : Code :=
{
  name := "readline"
  qualname := "BZ2File.readline"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Read a line of uncompressed bytes from the file.\n\nThe terminating newline (if present) is retained. If size is\nnon-negative, no more than size bytes will be read (in which\ncase the line may be incomplete). Returns b'' if already at EOF.\n", .str "__index__", .str "Integer argument expected"]
  names := #["isinstance", "int", "hasattr", "TypeError", "__index__", "_check_can_read", "_buffer", "readline"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_bz2_py_BZ2File_readline_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt16 rt20 : Rt) (g1 arg1 g3 call5 arg0 m10 self11 call12 a15 m17 self18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_read" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "readline" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [arg1]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 rt20 rt24 rt25 rt27 rt31 : Rt) (g1 arg1 g3 call5 g9 call11 m16 self17 call18 arg0 m21 self22 call23 a26 m28 self29 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "hasattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, .str "__index__"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (arg1) "__index__" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_read" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "readline" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [call18]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg1 g3 call5 g9 call11 g15 call17 ev19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "hasattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, .str "__index__"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "TypeError" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [.str "Integer argument expected"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call17) (Val.null) (rt18) = .error (.exc ev19) rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .error (.exc (ev19)) (excFinalRt P { f with instrPtr := 52 } (ev19) (rt20)))

theorem w17h_Lib_bz2_py_BZ2File_readline_wp : w17h_Lib_bz2_py_BZ2File_readline_spec := by
  unfold w17h_Lib_bz2_py_BZ2File_readline_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_bz2_py_BZ2File_readlines_code : Code :=
{
  name := "readlines"
  qualname := "BZ2File.readlines"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Read a list of lines of uncompressed bytes from the file.\n\nsize can be specified to control the number of lines read: no\nfurther lines will be read once the total size of the lines read\nso far equals or exceeds size.\n", .str "__index__", .str "Integer argument expected"]
  names := #["isinstance", "int", "hasattr", "TypeError", "__index__", "_check_can_read", "_buffer", "readlines"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_bz2_py_BZ2File_readlines_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readlines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt16 rt20 : Rt) (g1 arg1 g3 call5 arg0 m10 self11 call12 a15 m17 self18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readlines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_read" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "readlines" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [arg1]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 rt20 rt24 rt25 rt27 rt31 : Rt) (g1 arg1 g3 call5 g9 call11 m16 self17 call18 arg0 m21 self22 call23 a26 m28 self29 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readlines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "hasattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, .str "__index__"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (arg1) "__index__" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_read" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "readlines" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [call18]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg1 g3 call5 g9 call11 g15 call17 ev19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_readlines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "hasattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, .str "__index__"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "TypeError" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [.str "Integer argument expected"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call17) (Val.null) (rt18) = .error (.exc ev19) rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .error (.exc (ev19)) (excFinalRt P { f with instrPtr := 52 } (ev19) (rt20)))

theorem w17h_Lib_bz2_py_BZ2File_readlines_wp : w17h_Lib_bz2_py_BZ2File_readlines_spec := by
  unfold w17h_Lib_bz2_py_BZ2File_readlines_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_bz2_py_BZ2File_write_code : Code :=
{
  name := "write"
  qualname := "BZ2File.write"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Write a byte string to the file.\n\nReturns the number of uncompressed bytes written, which is\nalways the length of data in bytes. Note that due to buffering,\nthe file on disk may not reflect the data written until close()\nis called.\n"]
  names := #["_check_can_write", "isinstance", "bytes", "bytearray", "len", "memoryview", "nbytes", "_compressor", "compress", "_fp", "write", "_pos"]
  localsplusnames := #["self", "data", "length", "compressed"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 23 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_bz2_py_BZ2File_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt22 rt26 rt27 rt29 rt33 rt34 rt37 rt38 : Rt) (arg0 m2 self3 call4 g6 arg1 g8 g10 call12 g16 call18 a21 m23 self24 call25 a28 m30 self31 call32 a35 res36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "bytes" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "bytearray" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok none ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (isFunction (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok false ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg1, .ref (rt11).heap.size]) [] ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "len" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [arg1]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_compressor" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "compress" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [arg1]) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_fp" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "write" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [call25]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_pos" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.binaryOp ctx 13 (a35) (call18) (rt34) = .ok res36 rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "_pos" (res36) (rt37) = .ok () rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (call18) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt22 rt24 rt28 rt29 rt31 rt35 rt36 rt39 rt40 : Rt) (arg0 m2 self3 call4 g6 arg1 g8 g10 call12 g16 call18 a21 a23 m25 self26 call27 a30 m32 self33 call34 a37 res38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_bz2_py_BZ2File_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "bytes" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "bytearray" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok none ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (isFunction (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok false ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg1, .ref (rt11).heap.size]) [] ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "memoryview" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [arg1]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call18) "nbytes" (rt19) = .ok a21 rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_compressor" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "compress" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [call18]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_fp" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "write" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call27]) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_pos" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.binaryOp ctx 13 (a37) (a21) (rt36) = .ok res38 rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_pos" (res38) (rt39) = .ok () rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (a21) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 })

theorem w17h_Lib_bz2_py_BZ2File_write_wp : w17h_Lib_bz2_py_BZ2File_write_spec := by
  unfold w17h_Lib_bz2_py_BZ2File_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_lzma_py_LZMAFile___init___code (k_3 : Val) (k_9 : Val) (k_10 : Val) (k_11 : Val) : Code :=
{
  name := "__init__"
  qualname := "LZMAFile.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 4
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Open an LZMA-compressed file in binary mode.\n\nfilename can be either an actual file name (given as a str,\nbytes, or PathLike object), in which case the named file is\nopened, or it can be an existing file object to read from or\nwrite to.\n\nmode can be \"r\" for reading (default), \"w\" for (over)writing,\n\"x\" for creating exclusively, or \"a\" for appending. These can\nequivalently be given as \"rb\", \"wb\", \"xb\" and \"ab\" respectively.\n\nformat specifies the container format to use for the file.\nIf mode is \"r\", this defaults to FORMAT_AUTO. Otherwise, the\ndefault is FORMAT_XZ.\n\ncheck specifies the integrity check to use. This argument can\nonly be used when opening a file for writing. For FORMAT_XZ,\nthe default is CHECK_CRC64. FORMAT_ALONE and FORMAT_RAW do not\nsupport integrity checks - for these formats, check must be\nomitted, or be CHECK_NONE.\n\nWhen opening a file for reading, the *preset* argument is not\nmeaningful, and should be omitted. The *filters* argument should\nalso be omitted, except when format is FORMAT_RAW (in which case\nit is required).\n\nWhen opening a file for writing, the settings used by the\ncompressor can be specified either as a preset compression\nlevel (with the *preset* argument), or in detail as a custom\nfilter chain (with the *filters* argument). For FORMAT_XZ and\nFORMAT_ALONE, the default is to use the PRESET_DEFAULT preset\nlevel. For FORMAT_RAW, the caller must always specify a filter\nchain; the raw compressor does not support preset compression\nlevels.\n\npreset (if provided) should be an integer in the range 0-9,\noptionally OR-ed with the constant PRESET_EXTREME.\n\nfilters (if provided) should be a sequence of dicts. Each dict\nshould have an entry for \"id\" indicating ID of the filter, plus\nadditional entries for options to the filter.\n", .str "Cannot specify an integrity check when opening a file for reading", .str "Cannot specify a preset compression level when opening a file for reading", k_3, .str "Invalid mode: {!r}", .str "b", .str "read", .str "write", .str "filename must be a str, bytes, file or PathLike object", k_9, k_10, k_11]
  names := #["_fp", "_closefp", "_mode", "ValueError", "FORMAT_AUTO", "_MODE_READ", "FORMAT_XZ", "_MODE_WRITE", "LZMACompressor", "_compressor", "_pos", "format", "isinstance", "str", "bytes", "os", "PathLike", "builtins", "open", "hasattr", "TypeError", "_streams", "DecompressReader", "LZMADecompressor", "LZMAError", "io", "BufferedReader", "_buffer"]
  localsplusnames := #["self", "filename", "mode", "format", "check", "preset", "filters", "mode_code", "raw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 10 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .JUMP_FORWARD, arg := 75 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 11 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 26 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 5 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 112 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 60 }, { op := .LOAD_GLOBAL, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 112 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 11 }, { op := .LOAD_GLOBAL, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 74 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 54 }, { op := .LOAD_CONST, arg := 9 }, { op := .CALL_KW, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_lzma_py_LZMAFile___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_9 k_10 k_11 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_lzma_py_LZMAFile___init___code k_3 k_9 k_10 k_11) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt7 rt9 rt10 rt14 rt16 rt18 : Rt) (k_3 k_9 k_10 k_11 arg0 arg2 g8 m11 self12 call13 call15 ev17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_lzma_py_LZMAFile___init___code k_3 k_9 k_10 k_11) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_closefp" (.bool false) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_mode" (.none) (rt2) = .ok () rt3) →
    (∀ ctx, om.contains ctx (k_10) (arg2) (rt3) = .ok false rt5) →
    (∀ ctx, om.contains ctx (k_11) (arg2) (rt5) = .ok false rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "ValueError" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getMethod ctx (.str "Invalid mode: {!r}") "format" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg2]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (g8) (rt14) = .ok none (rt14)) →
    (isFunction (g8) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call15) (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 154 } (ev17) (rt18))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt16 rt17 rt18 rt20 rt22 rt24 rt26 rt27 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 rt50 : Rt) (k_3 k_9 k_10 k_11 arg0 arg2 arg3 g8 g10 g12 arg4 arg5 arg6 callkw15 g19 arg1 g21 g23 g25 a28 call29 g33 call35 g39 call41 g45 call47 ev49 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_lzma_py_LZMAFile___init___code k_3 k_9 k_10 k_11) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    f.fast[6]? = some arg6 →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_closefp" (.bool false) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_mode" (.none) (rt2) = .ok () rt3) →
    (∀ ctx, om.contains ctx (k_10) (arg2) (rt3) = .ok false rt5) →
    (∀ ctx, om.contains ctx (k_11) (arg2) (rt5) = .ok true rt7) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "FORMAT_XZ" r = .ok g8 { r with rt := rt9 }) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_MODE_WRITE" r = .ok g10 { r with rt := rt11 }) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "LZMACompressor" r = .ok g12 { r with rt := rt13 }) →
    (kwNames (k_3) (rt13) = .ok kw14 (rt13)) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [g8, arg4, arg5, arg6]) kw14 (rt13) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_compressor" (callkw15) (rt16) = .ok () rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_pos" (Val.int 0) (rt17) = .ok () rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "isinstance" r = .ok g19 { r with rt := rt20 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "str" r = .ok g21 { r with rt := rt22 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "bytes" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "os" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.getAttr ctx (g25) "PathLike" (rt26) = .ok a28 rt27) →
    (methodParts (g19) ({ rt27 with heap := (rt27).heap.push (.tuple ([g21, g23, a28] : List Val).toArray) }) = .ok none ({ rt27 with heap := (rt27).heap.push (.tuple ([g21, g23, a28] : List Val).toArray) })) →
    (isFunction (g19) ({ rt27 with heap := (rt27).heap.push (.tuple ([g21, g23, a28] : List Val).toArray) }) = .ok false ({ rt27 with heap := (rt27).heap.push (.tuple ([g21, g23, a28] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg1, .ref (rt27).heap.size]) [] ({ rt27 with heap := (rt27).heap.push (.tuple ([g21, g23, a28] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok false rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "hasattr" r = .ok g33 { r with rt := rt34 }) →
    (methodParts (g33) (rt34) = .ok none (rt34)) →
    (isFunction (g33) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [arg1, .str "read"]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call35) (rt36) = .ok false rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "hasattr" r = .ok g39 { r with rt := rt40 }) →
    (methodParts (g39) (rt40) = .ok none (rt40)) →
    (isFunction (g39) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) [arg1, .str "write"]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call41) (rt42) = .ok false rt44) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt44 → loadGlobal e "TypeError" r = .ok g45 { r with rt := rt46 }) →
    (methodParts (g45) (rt46) = .ok none (rt46)) →
    (isFunction (g45) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (g45) (withSelf (.null) [.str "filename must be a str, bytes, file or PathLike object"]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call47) (Val.null) (rt48) = .error (.exc ev49) rt50) →
    ∀ fuel : Nat, evalFrame P om (fuel + 64) f none rt = .error (.exc (ev49)) (excFinalRt P { f with instrPtr := 314 } (ev49) (rt50))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt7 rt9 rt11 rt14 rt15 rt16 rt18 rt20 rt22 rt24 rt25 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt44 rt46 rt48 : Rt) (k_3 k_9 k_10 k_11 arg0 arg2 arg3 g8 g10 arg4 arg5 arg6 callkw13 g17 arg1 g19 g21 g23 a26 call27 g31 call33 g37 call39 g43 call45 ev47 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_lzma_py_LZMAFile___init___code k_3 k_9 k_10 k_11) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    f.fast[6]? = some arg6 →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_closefp" (.bool false) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_mode" (.none) (rt2) = .ok () rt3) →
    (∀ ctx, om.contains ctx (k_10) (arg2) (rt3) = .ok false rt5) →
    (∀ ctx, om.contains ctx (k_11) (arg2) (rt5) = .ok true rt7) →
    (arg3 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_MODE_WRITE" r = .ok g8 { r with rt := rt9 }) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "LZMACompressor" r = .ok g10 { r with rt := rt11 }) →
    (kwNames (k_3) (rt11) = .ok kw12 (rt11)) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [arg3, arg4, arg5, arg6]) kw12 (rt11) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_compressor" (callkw13) (rt14) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_pos" (Val.int 0) (rt15) = .ok () rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "isinstance" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "str" r = .ok g19 { r with rt := rt20 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "bytes" r = .ok g21 { r with rt := rt22 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "os" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "PathLike" (rt24) = .ok a26 rt25) →
    (methodParts (g17) ({ rt25 with heap := (rt25).heap.push (.tuple ([g19, g21, a26] : List Val).toArray) }) = .ok none ({ rt25 with heap := (rt25).heap.push (.tuple ([g19, g21, a26] : List Val).toArray) })) →
    (isFunction (g17) ({ rt25 with heap := (rt25).heap.push (.tuple ([g19, g21, a26] : List Val).toArray) }) = .ok false ({ rt25 with heap := (rt25).heap.push (.tuple ([g19, g21, a26] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, .ref (rt25).heap.size]) [] ({ rt25 with heap := (rt25).heap.push (.tuple ([g19, g21, a26] : List Val).toArray) }) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok false rt30) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "hasattr" r = .ok g31 { r with rt := rt32 }) →
    (methodParts (g31) (rt32) = .ok none (rt32)) →
    (isFunction (g31) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) [arg1, .str "read"]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call33) (rt34) = .ok false rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "hasattr" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g37) (rt38) = .ok none (rt38)) →
    (isFunction (g37) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g37) (withSelf (.null) [arg1, .str "write"]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call39) (rt40) = .ok false rt42) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt42 → loadGlobal e "TypeError" r = .ok g43 { r with rt := rt44 }) →
    (methodParts (g43) (rt44) = .ok none (rt44)) →
    (isFunction (g43) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (g43) (withSelf (.null) [.str "filename must be a str, bytes, file or PathLike object"]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call45) (Val.null) (rt46) = .error (.exc ev47) rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 61) f none rt = .error (.exc (ev47)) (excFinalRt P { f with instrPtr := 314 } (ev47) (rt48)))

theorem w17h_Lib_lzma_py_LZMAFile___init___wp : w17h_Lib_lzma_py_LZMAFile___init___spec := by
  unfold w17h_Lib_lzma_py_LZMAFile___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_lzma_py_LZMAFile_write_code : Code :=
{
  name := "write"
  qualname := "LZMAFile.write"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Write a bytes object to the file.\n\nReturns the number of uncompressed bytes written, which is\nalways the length of data in bytes. Note that due to buffering,\nthe file on disk may not reflect the data written until close()\nis called.\n"]
  names := #["_check_can_write", "isinstance", "bytes", "bytearray", "len", "memoryview", "nbytes", "_compressor", "compress", "_fp", "write", "_pos"]
  localsplusnames := #["self", "data", "length", "compressed"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 23 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_lzma_py_LZMAFile_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_lzma_py_LZMAFile_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt22 rt26 rt27 rt29 rt33 rt34 rt37 rt38 : Rt) (arg0 m2 self3 call4 g6 arg1 g8 g10 call12 g16 call18 a21 m23 self24 call25 a28 m30 self31 call32 a35 res36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_lzma_py_LZMAFile_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "bytes" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "bytearray" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok none ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (isFunction (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok false ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg1, .ref (rt11).heap.size]) [] ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "len" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [arg1]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_compressor" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "compress" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [arg1]) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_fp" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "write" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [call25]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_pos" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.binaryOp ctx 13 (a35) (call18) (rt34) = .ok res36 rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "_pos" (res36) (rt37) = .ok () rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (call18) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt22 rt24 rt28 rt29 rt31 rt35 rt36 rt39 rt40 : Rt) (arg0 m2 self3 call4 g6 arg1 g8 g10 call12 g16 call18 a21 a23 m25 self26 call27 a30 m32 self33 call34 a37 res38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_lzma_py_LZMAFile_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_check_can_write" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "bytes" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "bytearray" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok none ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (isFunction (g6) ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok false ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg1, .ref (rt11).heap.size]) [] ({ rt11 with heap := (rt11).heap.push (.tuple ([g8, g10] : List Val).toArray) }) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "memoryview" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [arg1]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call18) "nbytes" (rt19) = .ok a21 rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_compressor" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "compress" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [call18]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_fp" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "write" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call27]) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_pos" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.binaryOp ctx 13 (a37) (a21) (rt36) = .ok res38 rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_pos" (res38) (rt39) = .ok () rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (a21) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 })

theorem w17h_Lib_lzma_py_LZMAFile_write_wp : w17h_Lib_lzma_py_LZMAFile_write_spec := by
  unfold w17h_Lib_lzma_py_LZMAFile_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_hmac_py_HMAC___init___code : Code :=
{
  name := "__init__"
  qualname := "HMAC.__init__"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Create a new HMAC object.\n\nkey: bytes or buffer, key for the keyed hash object.\nmsg: bytes or buffer, Initial input for the hash or None.\ndigestmod: A hash name suitable for hashlib.new(). *OR*\n           A hashlib constructor returning a new hash object. *OR*\n           A module supporting PEP 247.\n\n           Required as of 3.8, despite its position after the optional\n           msg argument.  Passing it as a keyword argument is\n           recommended, though not required for legacy API reasons.\n", .str "key: expected bytes or bytearray, but got ", .str "Missing required argument 'digestmod'."]
  names := #["isinstance", "bytes", "bytearray", "TypeError", "type", "__name__", "_HMAC__init"]
  localsplusnames := #["self", "key", "msg", "digestmod"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_hmac_py_HMAC___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_HMAC___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 rt22 rt24 : Rt) (g1 arg1 g3 g5 call7 g11 g13 call15 a18 call21 ev23 : Val) (cv19 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_HMAC___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "TypeError" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "type" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg1]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call15) "__name__" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.repr ctx (a18) (rt17) = .ok (.str cv19) rt20) →
    (methodParts (g11) (rt20) = .ok none (rt20)) →
    (isFunction (g11) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [.str (String.join (([Val.str "key: expected bytes or bytearray, but got ", Val.str cv19] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call21) (Val.null) (rt22) = .error (.exc ev23) rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .error (.exc (ev23)) (excFinalRt P { f with instrPtr := 63 } (ev23) (rt24))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt17 : Rt) (g1 arg1 g3 g5 call7 arg3 arg0 m14 self15 arg2 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_HMAC___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg3) (rt10) = .ok true rt12) →
    (∀ ctx, om.getMethod ctx (arg0) "_HMAC__init" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg1, arg2, arg3]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg1 g3 g5 call7 arg3 g13 call15 ev17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_HMAC___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg3) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "TypeError" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str "Missing required argument 'digestmod'."]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call15) (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 82 } (ev17) (rt18)))

theorem w17h_Lib_hmac_py_HMAC___init___wp : w17h_Lib_hmac_py_HMAC___init___spec := by
  unfold w17h_Lib_hmac_py_HMAC___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_hmac_py_digest_code : Code :=
{
  name := "digest"
  qualname := "digest"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Fast inline implementation of HMAC.\n\nkey: bytes or buffer, The key for the keyed hash object.\nmsg: bytes or buffer, Input message.\ndigest: A hash name suitable for hashlib.new() for best performance. *OR*\n        A hashlib constructor returning a new hash object. *OR*\n        A module supporting PEP 247.\n"]
  names := #["_hashopenssl", "isinstance", "str", "_functype", "hmac_digest", "OverflowError", "_compute_digest_fallback", "UnsupportedDigestmodError", "_hmac", "compute_digest", "UnknownHashError"]
  localsplusnames := #["key", "msg", "digest"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 1 }, { op := .LOAD_FAST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 117 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 92 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[171, 22, 66, 8, 0, 193, 37, 22, 66, 59, 0, 194, 8, 23, 66, 56, 3, 194, 33, 20, 66, 56, 3, 194, 55, 1, 66, 56, 3, 194, 59, 27, 67, 25, 3, 195, 24, 1, 67, 25, 3]
}

def w17h_Lib_hmac_py_digest_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 : Rt) (g1 g5 arg2 g7 g9 call11 g15 a18 arg0 arg1 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_functype" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok none ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (isFunction (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok false ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2, .ref (rt10).heap.size]) [] ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_hashopenssl" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "hmac_digest" (rt16) = .ok a18 rt17) →
    (methodParts (a18) (rt17) = .ok none (rt17)) →
    (isFunction (a18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) [arg0, arg1, arg2]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 g5 g9 arg0 arg1 arg2 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_hmac" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.isTrue ctx (g5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_compute_digest_fallback" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, arg1, arg2]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (g1 g5 arg2 g7 g9 call11 g15 g19 arg0 arg1 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_functype" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok none ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (isFunction (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok false ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2, .ref (rt10).heap.size]) [] ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_hmac" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.isTrue ctx (g15) (rt16) = .ok false rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "_compute_digest_fallback" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg0, arg1, arg2]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 : Rt) (g1 g5 g9 arg2 g11 call13 g17 a20 arg0 arg1 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_hmac" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.isTrue ctx (g5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "str" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_hmac" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "compute_digest" (rt18) = .ok a20 rt19) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [arg0, arg1, arg2]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 g5 g9 arg2 g11 call13 g17 arg0 arg1 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_hmac" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.isTrue ctx (g5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "str" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_compute_digest_fallback" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg0, arg1, arg2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 : Rt) (g1 g5 arg2 g7 g9 call11 g15 g19 g21 call23 g27 a30 arg0 arg1 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_functype" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok none ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (isFunction (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok false ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2, .ref (rt10).heap.size]) [] ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_hmac" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.isTrue ctx (g15) (rt16) = .ok true rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "isinstance" r = .ok g19 { r with rt := rt20 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "str" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g19) (rt22) = .ok none (rt22)) →
    (isFunction (g19) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg2, g21]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_hmac" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "compute_digest" (rt28) = .ok a30 rt29) →
    (methodParts (a30) (rt29) = .ok none (rt29)) →
    (isFunction (a30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (a30) (withSelf (.null) [arg0, arg1, arg2]) [] (rt29) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 : Rt) (g1 g5 arg2 g7 g9 call11 g15 g19 g21 call23 g27 arg0 arg1 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_hmac_py_digest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_hashopenssl" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_functype" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok none ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (isFunction (g5) ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok false ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2, .ref (rt10).heap.size]) [] ({ rt10 with heap := (rt10).heap.push (.tuple ([g7, g9] : List Val).toArray) }) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_hmac" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.isTrue ctx (g15) (rt16) = .ok true rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "isinstance" r = .ok g19 { r with rt := rt20 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "str" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g19) (rt22) = .ok none (rt22)) →
    (isFunction (g19) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg2, g21]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok false rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_compute_digest_fallback" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g27) (rt28) = .ok none (rt28)) →
    (isFunction (g27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [arg0, arg1, arg2]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w17h_Lib_hmac_py_digest_wp : w17h_Lib_hmac_py_digest_spec := by
  unfold w17h_Lib_hmac_py_digest_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_uuid_py_getnode_code : Code :=
{
  name := "getnode"
  qualname := "getnode"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get the hardware address as a 48-bit positive integer.\n\nThe first time this runs, it may launch a separate program, which could\nbe quite slow.  If all attempts to obtain the hardware address fail, we\nchoose a random 48-bit number with its eighth bit set to 1 as recommended\nin RFC 4122.\n", .str "_random_getnode() returned invalid value: {}", .int (281474976710656)]
  names := #["_node", "_GETTERS", "_random_getnode", "format"]
  localsplusnames := #["getter"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_GLOBAL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[167, 7, 65, 54, 4, 193, 54, 2, 65, 59, 7]
}

def w17h_Lib_uuid_py_getnode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_uuid_py_getnode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_node" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt12 rt13 rt17 rt19 rt21 rt23 : Rt) (g1 g3 g5 res7 it9 idx10 m14 self15 g16 call18 call20 ev22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_uuid_py_getnode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_node" r = .ok g1 { r with rt := rt2 }) →
    (g1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_GETTERS" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_random_getnode" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.binaryOp ctx 0 (g3) (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list ([g5] : List Val).toArray) }) = .ok res7 rt8) →
    (∀ e c, (getIterStack e c (res7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    (∀ ctx, om.getMethod ctx (.str "_random_getnode() returned invalid value: {}") "format" (rt12) = .ok (m14, self15) rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_node" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (m14) (rt17) = .ok none (rt17)) →
    (isFunction (m14) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [g16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (methodParts (.cls "AssertionError") (rt19) = .ok none (rt19)) →
    (isFunction (.cls "AssertionError") (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (.cls "AssertionError") (withSelf (call18) []) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call20) (Val.null) (rt21) = .error (.exc ev22) rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .error (.exc (ev22)) (excFinalRt P { f with instrPtr := 117 } (ev22) (rt23))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_uuid_py_getnode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_node" r = .ok g1 { r with rt := rt2 }) →
    (g1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_node" r = .ok g3 { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (g3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt17 rt19 rt20 rt21 rt25 rt27 rt29 rt31 : Rt) (g1 g3 g5 res7 it9 idx10 item12 idx13 call15 g18 m22 self23 g24 call26 call28 ev30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_uuid_py_getnode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_node" r = .ok g1 { r with rt := rt2 }) →
    (g1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_GETTERS" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_random_getnode" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.binaryOp ctx 0 (g3) (.ref (rt6).heap.size) ({ rt6 with heap := (rt6).heap.push (.list ([g5] : List Val).toArray) }) = .ok res7 rt8) →
    (∀ e c, (getIterStack e c (res7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (0 < f.fast.size) →
    (methodParts (item12) (rt14) = .ok none (rt14)) →
    (isFunction (item12) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (item12) (withSelf (.null) []) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ((dictSetStr f.globals "_node" (call15) : RM Unit) (rt16) = .ok () rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_node" r = .ok g18 { r with rt := rt19 }) →
    (g18 = .none) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ ctx, om.getMethod ctx (.str "_random_getnode() returned invalid value: {}") "format" (rt20) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "_node" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (m22) (rt25) = .ok none (rt25)) →
    (isFunction (m22) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [g24]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (.cls "AssertionError") (rt27) = .ok none (rt27)) →
    (isFunction (.cls "AssertionError") (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (.cls "AssertionError") (withSelf (call26) []) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call28) (Val.null) (rt29) = .error (.exc ev30) rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .error (.exc (ev30)) (excFinalRt P { f with instrPtr := 117 } (ev30) (rt31)))

theorem w17h_Lib_uuid_py_getnode_wp : w17h_Lib_uuid_py_getnode_spec := by
  unfold w17h_Lib_uuid_py_getnode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_uuid_py_uuid4_code : Code :=
{
  name := "uuid4"
  qualname := "uuid4"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Generate a random UUID."]
  names := #["int", "from_bytes", "os", "urandom", "_RFC_4122_CLEARFLAGS_MASK", "_RFC_4122_VERSION_4_FLAGS", "UUID", "_from_int"]
  localsplusnames := #["int_uuid_4"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 16 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_uuid_py_uuid4_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_uuid_py_uuid4_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "int" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt24 rt28 : Rt) (g1 m4 self5 g6 a9 call10 call12 g14 res16 g18 res20 g22 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_uuid_py_uuid4_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "int" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "from_bytes" (rt2) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "os" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "urandom" (rt7) = .ok a9 rt8) →
    (methodParts (a9) (rt8) = .ok none (rt8)) →
    (isFunction (a9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (a9) (withSelf (.null) [Val.int 16]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (m4) (rt11) = .ok none (rt11)) →
    (isFunction (m4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_RFC_4122_CLEARFLAGS_MASK" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.binaryOp ctx 14 (call12) (g14) (rt15) = .ok res16 rt17) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_RFC_4122_VERSION_4_FLAGS" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.binaryOp ctx 20 (res16) (g18) (rt19) = .ok res20 rt21) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "UUID" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getMethod ctx (g22) "_from_int" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [res20]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 })

theorem w17h_Lib_uuid_py_uuid4_wp : w17h_Lib_uuid_py_uuid4_spec := by
  unfold w17h_Lib_uuid_py_uuid4_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_IncrementalEncoder___init___code : Code :=
{
  name := "__init__"
  qualname := "IncrementalEncoder.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "\nCreates an IncrementalEncoder instance.\n\nThe IncrementalEncoder may use different error handling schemes by\nproviding the errors keyword argument. See the module docstring\nfor a list of possible values.\n"]
  names := #["errors", "buffer"]
  localsplusnames := #["self", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_IncrementalEncoder___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_IncrementalEncoder___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_IncrementalEncoder___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "buffer" (.str "") (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_IncrementalEncoder___init___wp : w17h_Lib_codecs_py_IncrementalEncoder___init___spec := by
  unfold w17h_Lib_codecs_py_IncrementalEncoder___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_IncrementalDecoder___init___code : Code :=
{
  name := "__init__"
  qualname := "IncrementalDecoder.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "\nCreate an IncrementalDecoder instance.\n\nThe IncrementalDecoder may use different error handling schemes by\nproviding the errors keyword argument. See the module docstring\nfor a list of possible values.\n"]
  names := #["errors"]
  localsplusnames := #["self", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_IncrementalDecoder___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_IncrementalDecoder___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_IncrementalDecoder___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_IncrementalDecoder___init___wp : w17h_Lib_codecs_py_IncrementalDecoder___init___spec := by
  unfold w17h_Lib_codecs_py_IncrementalDecoder___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_StreamWriter___init___code : Code :=
{
  name := "__init__"
  qualname := "StreamWriter.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Creates a StreamWriter instance.\n\nstream must be a file-like object open for writing.\n\nThe StreamWriter may use different error handling\nschemes by providing the errors keyword argument. These\nparameters are predefined:\n\n 'strict' - raise a ValueError (or a subclass)\n 'ignore' - ignore the character and continue with the next\n 'replace'- replace with a suitable replacement character\n 'xmlcharrefreplace' - Replace with the appropriate XML\n                       character reference.\n 'backslashreplace'  - Replace with backslashed escape\n                       sequences.\n 'namereplace'       - Replace with \\N{...} escape sequences.\n\nThe set of allowed parameter values can be extended via\nregister_error.\n"]
  names := #["stream", "errors"]
  localsplusnames := #["self", "stream", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_StreamWriter___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamWriter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamWriter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg2) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_StreamWriter___init___wp : w17h_Lib_codecs_py_StreamWriter___init___spec := by
  unfold w17h_Lib_codecs_py_StreamWriter___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_StreamReader___init___code : Code :=
{
  name := "__init__"
  qualname := "StreamReader.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Creates a StreamReader instance.\n\nstream must be a file-like object open for reading.\n\nThe StreamReader may use different error handling\nschemes by providing the errors keyword argument. These\nparameters are predefined:\n\n 'strict' - raise a ValueError (or a subclass)\n 'ignore' - ignore the character and continue with the next\n 'replace'- replace with a suitable replacement character\n 'backslashreplace' - Replace with backslashed escape sequences;\n\nThe set of allowed parameter values can be extended via\nregister_error.\n", .bytes []]
  names := #["stream", "errors", "bytebuffer", "charbuffertype", "_empty_charbuffer", "charbuffer", "linebuffer"]
  localsplusnames := #["self", "stream", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_StreamReader___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamReader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt8 rt9 rt10 rt12 rt13 : Rt) (arg1 arg0 arg2 m5 self6 call7 a11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamReader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "bytebuffer" (.bytes []) (rt2) = .ok () rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "charbuffertype" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_charbuffer" (call7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_charbuffer" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "charbuffer" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "linebuffer" (.none) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_StreamReader___init___wp : w17h_Lib_codecs_py_StreamReader___init___spec := by
  unfold w17h_Lib_codecs_py_StreamReader___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_StreamReader_reset_code : Code :=
{
  name := "reset"
  qualname := "StreamReader.reset"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Resets the codec buffers used for keeping internal state.\n\nNote that no stream repositioning should take place.\nThis method is primarily intended to be able to recover\nfrom decoding errors.\n\n", .bytes []]
  names := #["bytebuffer", "_empty_charbuffer", "charbuffer", "linebuffer"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_StreamReader_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamReader_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "bytebuffer" (.bytes []) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 : Rt) (arg0 a3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamReader_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "bytebuffer" (.bytes []) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_charbuffer" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "charbuffer" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "linebuffer" (.none) (rt4) = .ok () rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_StreamReader_reset_wp : w17h_Lib_codecs_py_StreamReader_reset_spec := by
  unfold w17h_Lib_codecs_py_StreamReader_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_StreamReaderWriter___init___code : Code :=
{
  name := "__init__"
  qualname := "StreamReaderWriter.__init__"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Creates a StreamReaderWriter instance.\n\nstream must be a Stream-like object.\n\nReader, Writer must be factory functions or classes\nproviding the StreamReader, StreamWriter interface resp.\n\nError handling is done in the same way as defined for the\nStreamWriter/Readers.\n\n"]
  names := #["stream", "reader", "writer", "errors"]
  localsplusnames := #["self", "stream", "Reader", "Writer", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_StreamReaderWriter___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamReaderWriter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt8 : Rt) (arg1 arg0 arg2 arg4 call2 arg3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamReaderWriter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (methodParts (arg2) (rt1) = .ok none (rt1)) →
    (isFunction (arg2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [arg1, arg4]) [] (rt1) = .ok call2 rt3) →
    (rt3.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "reader" (call2) (rt3) = .ok () rt4) →
    (methodParts (arg3) (rt4) = .ok none (rt4)) →
    (isFunction (arg3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) [arg1, arg4]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "writer" (call5) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg4) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_StreamReaderWriter___init___wp : w17h_Lib_codecs_py_StreamReaderWriter___init___spec := by
  unfold w17h_Lib_codecs_py_StreamReaderWriter___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_StreamRecoder___init___code : Code :=
{
  name := "__init__"
  qualname := "StreamRecoder.__init__"
  flags := 201326595
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Creates a StreamRecoder instance which implements a two-way\nconversion: encode and decode work on the frontend (the\ndata visible to .read() and .write()) while Reader and Writer\nwork on the backend (the data in stream).\n\nYou can use these objects to do transparent\ntranscodings from e.g. latin-1 to utf-8 and back.\n\nstream must be a file-like object.\n\nencode and decode must adhere to the Codec interface; Reader and\nWriter must be factory functions or classes providing the\nStreamReader and StreamWriter interfaces resp.\n\nError handling is done in the same way as defined for the\nStreamWriter/Readers.\n\n"]
  names := #["stream", "encode", "decode", "reader", "writer", "errors"]
  localsplusnames := #["self", "stream", "encode", "decode", "Reader", "Writer", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 22 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 22 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 96 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_StreamRecoder___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamRecoder___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt6 rt8 rt9 rt10 : Rt) (arg1 arg0 arg2 arg3 arg4 arg6 call4 arg5 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_StreamRecoder___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    f.fast[6]? = some arg6 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "encode" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "decode" (arg3) (rt2) = .ok () rt3) →
    (methodParts (arg4) (rt3) = .ok none (rt3)) →
    (isFunction (arg4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) [arg1, arg6]) [] (rt3) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "reader" (call4) (rt5) = .ok () rt6) →
    (methodParts (arg5) (rt6) = .ok none (rt6)) →
    (isFunction (arg5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (arg5) (withSelf (.null) [arg1, arg6]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "writer" (call7) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "errors" (arg6) (rt9) = .ok () rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_StreamRecoder___init___wp : w17h_Lib_codecs_py_StreamRecoder___init___spec := by
  unfold w17h_Lib_codecs_py_StreamRecoder___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_EncodedFile_code : Code :=
{
  name := "EncodedFile"
  qualname := "EncodedFile"
  flags := 67108867
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return a wrapped version of file which provides transparent\nencoding translation.\n\nData written to the wrapped file is decoded according\nto the given data_encoding and then encoded to the underlying\nfile using file_encoding. The intermediate data type\nwill usually be Unicode but depends on the specified codecs.\n\nBytes read from the file are decoded using file_encoding and then\npassed back to the caller encoded using data_encoding.\n\nIf file_encoding is not given, it defaults to data_encoding.\n\nerrors may be given to define the error handling. It defaults\nto 'strict' which causes ValueErrors to be raised in case an\nencoding error occurs.\n\nThe returned wrapped file object provides two extra attributes\n.data_encoding and .file_encoding which reflect the given\nparameters of the same name. The attributes can be used for\nintrospection by Python programs.\n\n"]
  names := #["lookup", "StreamRecoder", "encode", "decode", "streamreader", "streamwriter", "data_encoding", "file_encoding"]
  localsplusnames := #["file", "data_encoding", "file_encoding", "errors", "data_info", "file_info", "sr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 22 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 38 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_EncodedFile_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_EncodedFile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "lookup" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt15 rt17 rt20 rt21 rt22 : Rt) (arg2 arg1 g1 call3 g5 call7 g9 arg0 a12 a14 a16 a18 arg3 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_EncodedFile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "lookup" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "lookup" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "StreamRecoder" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (call3) "encode" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (call3) "decode" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (call7) "streamreader" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (call7) "streamwriter" (rt15) = .ok a18 rt17) →
    (methodParts (g9) (rt17) = .ok none (rt17)) →
    (isFunction (g9) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, a12, a14, a16, a18, arg3]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call19) "data_encoding" (arg1) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (call19) "file_encoding" (arg1) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call19) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_EncodedFile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "lookup" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt15 rt17 rt20 rt21 rt22 : Rt) (arg2 g1 arg1 call3 g5 call7 g9 arg0 a12 a14 a16 a18 arg3 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_EncodedFile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "lookup" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "lookup" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "StreamRecoder" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (call3) "encode" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (call3) "decode" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (call7) "streamreader" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (call7) "streamwriter" (rt15) = .ok a18 rt17) →
    (methodParts (g9) (rt17) = .ok none (rt17)) →
    (isFunction (g9) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, a12, a14, a16, a18, arg3]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call19) "data_encoding" (arg1) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (call19) "file_encoding" (arg2) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (call19) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_EncodedFile_wp : w17h_Lib_codecs_py_EncodedFile_spec := by
  unfold w17h_Lib_codecs_py_EncodedFile_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_codecs_py_make_encoding_map_code : Code :=
{
  name := "make_encoding_map"
  qualname := "make_encoding_map"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Creates an encoding map from a decoding map.\n\nIf a target mapping in the decoding map occurs multiple\ntimes, then that target is mapped to None (undefined mapping),\ncausing an exception when encountered by the charmap codec\nduring translation.\n\nOne example where this happens is cp875.py which decodes\nmultiple character to \\u001a.\n\n"]
  names := #["items"]
  localsplusnames := #["decoding_map", "m", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_codecs_py_make_encoding_map_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (mp1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_make_encoding_map_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 5 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt8 rt11 rt12 : Rt) (mp1 arg0 m5 self6 call7 it9 idx10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_make_encoding_map_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (mp1) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt8 rt11 rt14 rt17 rt19 rt20 rt21 : Rt) (mp1 arg0 m5 self6 call7 it9 idx10 item12 idx13 u15 u16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_make_encoding_map_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (∀ ctx, (unpackIterable om ctx (item12) 2 none : RM (List Val)) (rt14) = .ok [u15, u16] rt17) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (mp1) (u16) (rt17) = .ok true rt19) →
    (∀ ctx, om.setItem ctx (mp1) (u16) (.none) (rt19) = .ok () rt20) →
    ((rt20).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (mp1) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt8 rt11 rt14 rt17 rt19 rt20 rt21 : Rt) (mp1 arg0 m5 self6 call7 it9 idx10 item12 idx13 u15 u16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_codecs_py_make_encoding_map_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (∀ ctx, (unpackIterable om ctx (item12) 2 none : RM (List Val)) (rt14) = .ok [u15, u16] rt17) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (mp1) (u16) (rt17) = .ok false rt19) →
    (∀ ctx, om.setItem ctx (mp1) (u16) (u15) (rt19) = .ok () rt20) →
    ((rt20).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (mp1) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w17h_Lib_codecs_py_make_encoding_map_wp : w17h_Lib_codecs_py_make_encoding_map_spec := by
  unfold w17h_Lib_codecs_py_make_encoding_map_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_locale_py__group_code : Code :=
{
  name := "_group"
  qualname := "_group"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 10
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "mon_thousands_sep", .str "thousands_sep", .str "mon_grouping", .str "grouping", .str " ", .str "0123456789"]
  names := #["localeconv", "rstrip", "len", "_grouping_intervals", "append", "reverse", "join"]
  localsplusnames := #["s", "monetary", "conv", "thousands_sep", "grouping", "stripped", "right_spaces", "left_spaces", "groups", "interval"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_LOAD_FAST, arg := 33 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_LOAD_FAST, arg := 33 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST, arg := 5 }, { op := .STORE_FAST, arg := 0 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 7 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 30 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 9 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .JUMP_BACKWARD, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 115 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_locale_py__group_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 call3 arg1 res7 res11 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok false rt6) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "thousands_sep") (rt6) = .ok res7 rt8) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt8) = .ok false rt10) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "grouping") (rt10) = .ok res11 rt12) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res11) (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.ref (rt14).heap.size) { { rt14 with heap := (rt14).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt14 with heap := (rt14).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 call3 arg1 res9 res13 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok true rt6) →
    (∀ ctx, om.isTrue ctx (.str "mon_thousands_sep") (rt6) = .ok true rt8) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "mon_thousands_sep") (rt8) = .ok res9 rt10) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok false rt12) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "grouping") (rt12) = .ok res13 rt14) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 call3 arg1 res9 res13 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok true rt6) →
    (∀ ctx, om.isTrue ctx (.str "mon_thousands_sep") (rt6) = .ok false rt8) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "thousands_sep") (rt8) = .ok res9 rt10) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok false rt12) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "grouping") (rt12) = .ok res13 rt14) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 call3 arg1 res7 res13 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok false rt6) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "thousands_sep") (rt6) = .ok res7 rt8) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (.str "mon_grouping") (rt10) = .ok true rt12) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "mon_grouping") (rt12) = .ok res13 rt14) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 call3 arg1 res7 res13 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok false rt6) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "thousands_sep") (rt6) = .ok res7 rt8) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (.str "mon_grouping") (rt10) = .ok false rt12) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "grouping") (rt12) = .ok res13 rt14) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 call3 arg1 res9 res15 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok true rt6) →
    (∀ ctx, om.isTrue ctx (.str "mon_thousands_sep") (rt6) = .ok true rt8) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "mon_thousands_sep") (rt8) = .ok res9 rt10) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok true rt12) →
    (∀ ctx, om.isTrue ctx (.str "mon_grouping") (rt12) = .ok true rt14) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "mon_grouping") (rt14) = .ok res15 rt16) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res15) (rt16) = .ok false rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.ref (rt18).heap.size) { { rt18 with heap := (rt18).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt18 with heap := (rt18).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 call3 arg1 res9 res15 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok true rt6) →
    (∀ ctx, om.isTrue ctx (.str "mon_thousands_sep") (rt6) = .ok true rt8) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "mon_thousands_sep") (rt8) = .ok res9 rt10) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok true rt12) →
    (∀ ctx, om.isTrue ctx (.str "mon_grouping") (rt12) = .ok false rt14) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "grouping") (rt14) = .ok res15 rt16) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res15) (rt16) = .ok false rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.ref (rt18).heap.size) { { rt18 with heap := (rt18).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt18 with heap := (rt18).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 call3 arg1 res9 res15 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py__group_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "localeconv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt4) = .ok true rt6) →
    (∀ ctx, om.isTrue ctx (.str "mon_thousands_sep") (rt6) = .ok false rt8) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "thousands_sep") (rt8) = .ok res9 rt10) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt10) = .ok true rt12) →
    (∀ ctx, om.isTrue ctx (.str "mon_grouping") (rt12) = .ok true rt14) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "mon_grouping") (rt14) = .ok res15 rt16) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (res15) (rt16) = .ok false rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.ref (rt18).heap.size) { { rt18 with heap := (rt18).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) } with pyRecursionRemaining := ({ rt18 with heap := (rt18).heap.push (.tuple ([arg0, Val.int 0] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w17h_Lib_locale_py__group_wp : w17h_Lib_locale_py__group_spec := by
  unfold w17h_Lib_locale_py__group_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_locale_py_setlocale_code : Code :=
{
  name := "setlocale"
  qualname := "setlocale"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Set the locale for the given category.  The locale can be\na string, an iterable of two strings (language code and encoding),\nor None.\n\nIterables are converted to strings using the locale aliasing\nengine.  Locale strings are passed directly to the C lib.\n\ncategory may be given as one of the LC_* values.\n\n"]
  names := #["isinstance", "_builtin_str", "normalize", "_build_localename", "_setlocale"]
  localsplusnames := #["category", "locale"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_locale_py_setlocale_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_setlocale_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (arg1 g3 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_setlocale_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_setlocale" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (arg1 g3 g5 call7 g11 arg0 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_setlocale_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_builtin_str" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_setlocale" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0, arg1]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (arg1 g3 g5 call7 g11 g13 call15 call17 g19 arg0 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_setlocale_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_builtin_str" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "normalize" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_build_localename" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg1]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g11) (rt16) = .ok none (rt16)) →
    (isFunction (g11) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "_setlocale" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg0, call17]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17h_Lib_locale_py_setlocale_wp : w17h_Lib_locale_py_setlocale_spec := by
  unfold w17h_Lib_locale_py_setlocale_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_locale_py_getpreferredencoding_code : Code :=
{
  name := "getpreferredencoding"
  qualname := "getpreferredencoding"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return the charset that the user is likely using,\naccording to the system configuration.", .str "UTF-8 Mode affects locale.getpreferredencoding(). Consider locale.getencoding() instead.", .str "utf-8"]
  names := #["sys", "flags", "warn_default_encoding", "warnings", "warn", "EncodingWarning", "utf8_mode", "getencoding", "setlocale", "LC_CTYPE", "Error"]
  localsplusnames := #["do_setlocale", "warnings", "old_loc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 14 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 39 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 2, 16, 66, 44, 0, 194, 18, 9, 66, 61, 0, 194, 44, 11, 66, 58, 3, 194, 55, 2, 66, 61, 0, 194, 57, 1, 66, 58, 3, 194, 58, 3, 66, 61, 0, 194, 61, 18, 67, 15, 3]
}

def w17h_Lib_locale_py_getpreferredencoding_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_getpreferredencoding_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt11 rt15 rt17 rt19 rt20 rt22 rt25 : Rt) (g1 a4 a6 mod9 m12 self13 g14 call16 g18 a21 a23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_getpreferredencoding_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "flags" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "warn_default_encoding" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx (fr : Frame), om.importName ctx fr "warnings" (.none) (Val.int 0) (rt8) = .ok mod9 rt10) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod9) "warn" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "EncodingWarning" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (m12) (rt15) = .ok none (rt15)) →
    (isFunction (m12) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "UTF-8 Mode affects locale.getpreferredencoding(). Consider locale.getencoding() instead.", g14, Val.int 2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "sys" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (g18) "flags" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (a21) "utf8_mode" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.str "utf-8") { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt11 rt13 rt16 : Rt) (g1 a4 a6 g9 a12 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_getpreferredencoding_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "flags" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "warn_default_encoding" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "sys" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "flags" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "utf8_mode" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.str "utf-8") { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt11 rt15 rt17 rt19 rt20 rt22 rt25 rt27 rt29 rt31 rt33 rt35 rt37 rt39 rt41 rt43 rt45 rt47 rt49 : Rt) (g1 a4 a6 mod9 m12 self13 g14 call16 g18 a21 a23 arg0 g28 g30 call32 g34 g36 call38 g40 call42 g44 g46 call48 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_getpreferredencoding_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "flags" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "warn_default_encoding" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx (fr : Frame), om.importName ctx fr "warnings" (.none) (Val.int 0) (rt8) = .ok mod9 rt10) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod9) "warn" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "EncodingWarning" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (m12) (rt15) = .ok none (rt15)) →
    (isFunction (m12) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "UTF-8 Mode affects locale.getpreferredencoding(). Consider locale.getencoding() instead.", g14, Val.int 2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "sys" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (g18) "flags" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (a21) "utf8_mode" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    (∀ ctx, om.isTrue ctx (arg0) (rt25) = .ok true rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "setlocale" r = .ok g28 { r with rt := rt29 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "LC_CTYPE" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g28) (rt31) = .ok none (rt31)) →
    (isFunction (g28) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [g30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "setlocale" r = .ok g34 { r with rt := rt35 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "LC_CTYPE" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g34) (rt37) = .ok none (rt37)) →
    (isFunction (g34) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [g36, .str ""]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "getencoding" r = .ok g40 { r with rt := rt41 }) →
    (methodParts (g40) (rt41) = .ok none (rt41)) →
    (isFunction (g40) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) []) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "setlocale" r = .ok g44 { r with rt := rt45 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "LC_CTYPE" r = .ok g46 { r with rt := rt47 }) →
    (methodParts (g44) (rt47) = .ok none (rt47)) →
    (isFunction (g44) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (g44) (withSelf (.null) [g46, call32]) [] (rt47) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (call42) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt11 rt15 rt17 rt19 rt20 rt22 rt25 rt27 rt29 rt31 : Rt) (g1 a4 a6 mod9 m12 self13 g14 call16 g18 a21 a23 arg0 g28 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_getpreferredencoding_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "flags" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "warn_default_encoding" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx (fr : Frame), om.importName ctx fr "warnings" (.none) (Val.int 0) (rt8) = .ok mod9 rt10) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod9) "warn" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "EncodingWarning" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (m12) (rt15) = .ok none (rt15)) →
    (isFunction (m12) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "UTF-8 Mode affects locale.getpreferredencoding(). Consider locale.getencoding() instead.", g14, Val.int 2]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "sys" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (g18) "flags" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (a21) "utf8_mode" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    (∀ ctx, om.isTrue ctx (arg0) (rt25) = .ok false rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "getencoding" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt11 rt13 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 : Rt) (g1 a4 a6 g9 a12 a14 arg0 g19 g21 call23 g25 g27 call29 g31 call33 g35 g37 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_getpreferredencoding_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "flags" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "warn_default_encoding" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "sys" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "flags" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "utf8_mode" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.isTrue ctx (arg0) (rt16) = .ok true rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "setlocale" r = .ok g19 { r with rt := rt20 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "LC_CTYPE" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g19) (rt22) = .ok none (rt22)) →
    (isFunction (g19) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [g21]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "setlocale" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "LC_CTYPE" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g25) (rt28) = .ok none (rt28)) →
    (isFunction (g25) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [g27, .str ""]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "getencoding" r = .ok g31 { r with rt := rt32 }) →
    (methodParts (g31) (rt32) = .ok none (rt32)) →
    (isFunction (g31) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) []) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "setlocale" r = .ok g35 { r with rt := rt36 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "LC_CTYPE" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g35) (rt38) = .ok none (rt38)) →
    (isFunction (g35) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) [g37, call23]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (call33) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt11 rt13 rt16 rt18 rt20 rt22 : Rt) (g1 a4 a6 g9 a12 a14 arg0 g19 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_locale_py_getpreferredencoding_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "flags" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "warn_default_encoding" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "sys" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "flags" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "utf8_mode" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.isTrue ctx (arg0) (rt16) = .ok false rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "getencoding" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) []) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17h_Lib_locale_py_getpreferredencoding_wp : w17h_Lib_locale_py_getpreferredencoding_spec := by
  unfold w17h_Lib_locale_py_getpreferredencoding_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "_parse_python_tzpath"
  qualname := "_parse_python_tzpath"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.int (0), .str "Invalid paths specified in PYTHONTZPATH environment variable. ", k_2, k_3]
  names := #["split", "os", "pathsep", "tuple", "filter", "path", "isabs", "len", "warnings", "_get_invalid_paths_message", "warn", "InvalidTZPathWarning"]
  localsplusnames := #["env_var", "stacklevel", "raw_tzpath", "new_tzpath", "warnings", "msg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 34 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (k_3) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_wp : w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_spec := by
  unfold w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_zoneinfo__tzpath_py_find_tzfile_code : Code :=
{
  name := "find_tzfile"
  qualname := "find_tzfile"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Retrieve the path to a TZif file from a key."]
  names := #["_validate_tzfile_path", "TZPATH", "os", "path", "join", "isfile"]
  localsplusnames := #["key", "search_path", "filepath"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 76 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 73 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_zoneinfo__tzpath_py_find_tzfile_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_zoneinfo__tzpath_py_find_tzfile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_tzfile_path" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt10 : Rt) (g1 arg0 call3 g5 it7 idx8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_zoneinfo__tzpath_py_find_tzfile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_tzfile_path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "TZPATH" r = .ok g5 { r with rt := rt6 }) →
    (∀ e c, (getIterStack e c (g5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt15 rt17 rt21 rt23 rt24 rt26 rt30 rt32 : Rt) (g1 arg0 call3 g5 it7 idx8 item10 idx11 g13 a16 m18 self19 call20 g22 a25 m27 self28 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_zoneinfo__tzpath_py_find_tzfile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_tzfile_path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "TZPATH" r = .ok g5 { r with rt := rt6 }) →
    (∀ e c, (getIterStack e c (g5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "os" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "path" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "join" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [item10, arg0]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "os" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (g22) "path" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "isfile" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [call20]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok true rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (call20) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt12 rt14 rt15 rt17 rt21 rt23 rt24 rt26 rt30 rt32 rt33 : Rt) (g1 arg0 call3 g5 it7 idx8 item10 idx11 g13 a16 m18 self19 call20 g22 a25 m27 self28 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_zoneinfo__tzpath_py_find_tzfile_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_tzfile_path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "TZPATH" r = .ok g5 { r with rt := rt6 }) →
    (∀ e c, (getIterStack e c (g5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "os" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "path" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "join" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [item10, arg0]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "os" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (g22) "path" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "isfile" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [call20]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok false rt32) →
    ((rt32).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w17h_Lib_zoneinfo__tzpath_py_find_tzfile_wp : w17h_Lib_zoneinfo__tzpath_py_find_tzfile_spec := by
  unfold w17h_Lib_zoneinfo__tzpath_py_find_tzfile_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_mimetypes_py_MimeTypes_add_type_code (k_2 : Val) (k_5 : Val) (k_6 : Val) : Code :=
{
  name := "add_type"
  qualname := "MimeTypes.add_type"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Add a mapping between a type and an extension.\n\nWhen the extension is already known, the new\ntype will replace the old one. When the type\nis already known the extension will be added\nto the list of known extensions.\n\nIf strict is true, information will be added to\nlist of standard types, else to the list of non-standard\ntypes.\n\nValid extensions are empty or start with a '.'.\n", .str ".", k_2, .str "Undotted extensions", .str "Using undotted extensions is deprecated and will raise a ValueError in Python {remove}", k_5, k_6]
  names := #["startswith", "warnings", "_deprecated", "types_map", "types_map_inv", "setdefault", "append"]
  localsplusnames := #["self", "type", "ext", "strict", "_deprecated", "exts"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .IMPORT_NAME, arg := 6 }, { op := .IMPORT_FROM, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 37 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_mimetypes_py_MimeTypes_add_type_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_5 k_6 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_2 k_5 k_6 arg2 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg1) (rt2) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 : Rt) (k_2 k_5 k_6 arg2 m4 self5 call6 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg2) "startswith" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "."]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.isTrue ctx (arg1) (rt9) = .ok false rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt13 rt16 rt18 : Rt) (k_2 k_5 k_6 arg2 m4 self5 call6 mod10 impv12 callkw15 arg1 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg2) "startswith" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "."]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx (fr : Frame), om.importName ctx fr "warnings" (k_2) (Val.int 0) (rt9) = .ok mod10 rt11) →
    ((om.isLazyImport (mod10) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.importFrom ctx (mod10) "_deprecated" (rt11) = .ok impv12 rt13) →
    (4 < f.fast.size) →
    (kwNames (k_5) (rt13) = .ok kw14 (rt13)) →
    (methodParts (impv12) (rt13) = .ok none (rt13)) →
    (isFunction (impv12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (impv12) (withSelf (.null) [.str "Undotted extensions", .str "Using undotted extensions is deprecated and will raise a ValueError in Python {remove}", k_6]) kw14 (rt13) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt16) = .ok false rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt10 rt13 rt14 rt18 rt20 : Rt) (k_2 k_5 k_6 arg2 arg1 arg0 a6 arg3 res7 a11 res12 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (arg3) (rt5) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (res7) (arg2) (arg1) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg3) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.getMethod ctx (res12) "setdefault" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m15) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, .ref (rt14).heap.size]) [] ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call17) (arg2) (rt18) = .ok true rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt10 rt13 rt14 rt18 rt20 rt21 rt25 : Rt) (k_2 k_5 k_6 arg2 arg1 arg0 a6 arg3 res7 a11 res12 m15 self16 call17 m22 self23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg1) (rt2) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (arg3) (rt5) = .ok res7 rt8) →
    (∀ ctx, om.setItem ctx (res7) (arg2) (arg1) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.binaryOp ctx 26 (a11) (arg3) (rt10) = .ok res12 rt13) →
    (∀ ctx, om.getMethod ctx (res12) "setdefault" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m15) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, .ref (rt14).heap.size]) [] ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call17) (arg2) (rt18) = .ok false rt20) →
    (∀ ctx, om.getMethod ctx (call17) "append" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [arg2]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt12 rt15 rt16 rt17 rt20 rt21 rt25 rt27 : Rt) (k_2 k_5 k_6 arg2 m4 self5 call6 arg1 arg0 a13 arg3 res14 a18 res19 m22 self23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg2) "startswith" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "."]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.isTrue ctx (arg1) (rt9) = .ok true rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (arg3) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.setItem ctx (res14) (arg2) (arg1) (rt15) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 26 (a18) (arg3) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.getMethod ctx (res19) "setdefault" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m22) ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [arg1, .ref (rt21).heap.size]) [] ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) }) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call24) (arg2) (rt25) = .ok true rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt12 rt15 rt16 rt17 rt20 rt21 rt25 rt27 rt28 rt32 : Rt) (k_2 k_5 k_6 arg2 m4 self5 call6 arg1 arg0 a13 arg3 res14 a18 res19 m22 self23 call24 m29 self30 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg2) "startswith" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "."]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.isTrue ctx (arg1) (rt9) = .ok true rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 26 (a13) (arg3) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.setItem ctx (res14) (arg2) (arg1) (rt15) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 26 (a18) (arg3) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.getMethod ctx (res19) "setdefault" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m22) ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [arg1, .ref (rt21).heap.size]) [] ({ rt21 with heap := (rt21).heap.push (.list ([] : List Val).toArray) }) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call24) (arg2) (rt25) = .ok false rt27) →
    (∀ ctx, om.getMethod ctx (call24) "append" (rt27) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [arg2]) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt13 rt16 rt18 rt19 rt22 rt23 rt24 rt27 rt28 rt32 rt34 : Rt) (k_2 k_5 k_6 arg2 m4 self5 call6 mod10 impv12 callkw15 arg1 arg0 a20 arg3 res21 a25 res26 m29 self30 call31 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg2) "startswith" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "."]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx (fr : Frame), om.importName ctx fr "warnings" (k_2) (Val.int 0) (rt9) = .ok mod10 rt11) →
    ((om.isLazyImport (mod10) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.importFrom ctx (mod10) "_deprecated" (rt11) = .ok impv12 rt13) →
    (4 < f.fast.size) →
    (kwNames (k_5) (rt13) = .ok kw14 (rt13)) →
    (methodParts (impv12) (rt13) = .ok none (rt13)) →
    (isFunction (impv12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (impv12) (withSelf (.null) [.str "Undotted extensions", .str "Using undotted extensions is deprecated and will raise a ValueError in Python {remove}", k_6]) kw14 (rt13) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt16) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (arg3) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.setItem ctx (res21) (arg2) (arg1) (rt22) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.binaryOp ctx 26 (a25) (arg3) (rt24) = .ok res26 rt27) →
    (∀ ctx, om.getMethod ctx (res26) "setdefault" (rt27) = .ok (m29, self30) rt28) →
    (methodParts (m29) ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m29) ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [arg1, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call31) (arg2) (rt32) = .ok true rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt13 rt16 rt18 rt19 rt22 rt23 rt24 rt27 rt28 rt32 rt34 rt35 rt39 : Rt) (k_2 k_5 k_6 arg2 m4 self5 call6 mod10 impv12 callkw15 arg1 arg0 a20 arg3 res21 a25 res26 m29 self30 call31 m36 self37 call38 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_add_type_code k_2 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg2) "startswith" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "."]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx (fr : Frame), om.importName ctx fr "warnings" (k_2) (Val.int 0) (rt9) = .ok mod10 rt11) →
    ((om.isLazyImport (mod10) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.importFrom ctx (mod10) "_deprecated" (rt11) = .ok impv12 rt13) →
    (4 < f.fast.size) →
    (kwNames (k_5) (rt13) = .ok kw14 (rt13)) →
    (methodParts (impv12) (rt13) = .ok none (rt13)) →
    (isFunction (impv12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (impv12) (withSelf (.null) [.str "Undotted extensions", .str "Using undotted extensions is deprecated and will raise a ValueError in Python {remove}", k_6]) kw14 (rt13) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt16) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (arg3) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.setItem ctx (res21) (arg2) (arg1) (rt22) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.binaryOp ctx 26 (a25) (arg3) (rt24) = .ok res26 rt27) →
    (∀ ctx, om.getMethod ctx (res26) "setdefault" (rt27) = .ok (m29, self30) rt28) →
    (methodParts (m29) ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m29) ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [arg1, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call31) (arg2) (rt32) = .ok false rt34) →
    (∀ ctx, om.getMethod ctx (call31) "append" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [arg2]) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 })

theorem w17h_Lib_mimetypes_py_MimeTypes_add_type_wp : w17h_Lib_mimetypes_py_MimeTypes_add_type_spec := by
  unfold w17h_Lib_mimetypes_py_MimeTypes_add_type_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_mimetypes_py_MimeTypes_guess_type_code (k_1 : Val) (k_8 : Val) : Code :=
{
  name := "guess_type"
  qualname := "MimeTypes.guess_type"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 11
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Guess the type of a file which is either a URL or a path-like object.\n\nReturn value is a tuple (type, encoding) where type is None if\nthe type can't be guessed (no or unknown suffix) or a string\nof the form type/subtype, usable for a MIME Content-type\nheader; and encoding is None for no encoding or the name of\nthe program used to encode (e.g. compress or gzip).  The\nmappings are table driven.  Encoding suffixes are case\nsensitive; type suffixes are first tried case sensitive, then\ncase insensitive.\n\nThe suffixes .tgz, .taz and .tz (case sensitive!) are all\nmapped to '.tar.gz'.  (This is table-driven too, using the\ndictionary suffix_map.)\n\nOptional 'strict' argument when False adds a bunch of commonly found,\nbut non-standard types.\n", k_1, .str "data", .str ",", .str ";", .str "=", .str "/", .str "text/plain", k_8]
  names := #["os", "urllib.parse", "fspath", "parse", "urlparse", "scheme", "len", "path", "guess_file_type", "find", "posixpath", "_guess_file_type", "splitext"]
  localsplusnames := #["self", "url", "strict", "os", "urllib", "p", "scheme", "comma", "semi", "type", "posixpath"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 6 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 84 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .JUMP_FORWARD, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 42 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_mimetypes_py_MimeTypes_guess_type_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (k_1 k_8 mod1 mod3 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_guess_type_code k_1 k_8) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "os" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (3 < f.fast.size) →
    (∀ ctx (fr : Frame), om.importName ctx fr "urllib.parse" (.none) (Val.int 0) (rt2) = .ok mod3 rt4) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "fspath" (rt4) = .error (.exc ev5) rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 11 } (ev5) (rt6))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt10 rt12 rt16 rt17 rt20 rt21 rt26 : Rt) (k_1 k_8 mod1 mod3 m6 self7 arg1 call8 a11 m13 self14 call15 a18 arg0 m22 self23 arg2 callkw25 : Val) (kw24 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_guess_type_code k_1 k_8) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx (fr : Frame), om.importName ctx fr "os" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (3 < f.fast.size) →
    (∀ ctx (fr : Frame), om.importName ctx fr "urllib.parse" (.none) (Val.int 0) (rt2) = .ok mod3 rt4) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "fspath" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (mod3) "parse" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "urlparse" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call8]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call15) "scheme" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "guess_file_type" (rt20) = .ok (m22, self23) rt21) →
    (kwNames (k_1) (rt21) = .ok kw24 (rt21)) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call8, arg2]) kw24 (rt21) = .ok callkw25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (callkw25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17h_Lib_mimetypes_py_MimeTypes_guess_type_wp : w17h_Lib_mimetypes_py_MimeTypes_guess_type_spec := by
  unfold w17h_Lib_mimetypes_py_MimeTypes_guess_type_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_code : Code :=
{
  name := "guess_all_extensions"
  qualname := "MimeTypes.guess_all_extensions"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Guess the extensions for a file based on its MIME type.\n\nReturn value is a list of strings giving the possible filename\nextensions, including the leading dot ('.').  The extension is not\nguaranteed to have been associated with any particular data stream,\nbut would be mapped to the MIME type 'type' by guess_type().\n\nOptional 'strict' argument when false adds a bunch of commonly found,\nbut non-standard types.\n"]
  names := #["lower", "list", "types_map_inv", "get", "append"]
  localsplusnames := #["self", "type", "strict", "extensions", "ext"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 69 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt11 rt12 rt16 rt18 rt20 : Rt) (arg1 m2 self3 call4 g6 arg0 a9 res10 m13 self14 call15 call17 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "list" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (.bool true) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.getMethod ctx (res10) "get" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call4, .ref (rt12).heap.size]) [] ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g6) (rt16) = .ok none (rt16)) →
    (isFunction (g6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt18) = .ok true rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call17) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt11 rt12 rt16 rt18 rt20 rt21 rt24 rt25 rt29 rt32 rt33 : Rt) (arg1 m2 self3 call4 g6 arg0 a9 res10 m13 self14 call15 call17 arg2 a22 res23 m26 self27 call28 it30 idx31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "list" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (.bool true) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.getMethod ctx (res10) "get" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call4, .ref (rt12).heap.size]) [] ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g6) (rt16) = .ok none (rt16)) →
    (isFunction (g6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt18) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (a22) (.bool false) (rt21) = .ok res23 rt24) →
    (∀ ctx, om.getMethod ctx (res23) "get" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m26) ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [call4, .ref (rt25).heap.size]) [] ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call28) : RM (List Val)) (rt29) = .ok [it30, idx31] rt32) →
    (∀ e, (virtualNext e (it30) (idx31) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (call17) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt11 rt12 rt16 rt18 rt20 rt21 rt24 rt25 rt29 rt32 rt35 rt37 rt38 : Rt) (arg1 m2 self3 call4 g6 arg0 a9 res10 m13 self14 call15 call17 arg2 a22 res23 m26 self27 call28 it30 idx31 item33 idx34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "list" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (.bool true) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.getMethod ctx (res10) "get" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call4, .ref (rt12).heap.size]) [] ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g6) (rt16) = .ok none (rt16)) →
    (isFunction (g6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt18) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (a22) (.bool false) (rt21) = .ok res23 rt24) →
    (∀ ctx, om.getMethod ctx (res23) "get" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m26) ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [call4, .ref (rt25).heap.size]) [] ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call28) : RM (List Val)) (rt29) = .ok [it30, idx31] rt32) →
    (∀ e, (virtualNext e (it30) (idx31) : RM (Option (Val × Val))) (rt32) = .ok (some (item33, idx34)) rt35) →
    (4 < f.fast.size) →
    (∀ ctx, om.contains ctx (call17) (item33) (rt35) = .ok true rt37) →
    ((rt37).pendingExc = .null) →
    (∀ e, (virtualNext e (it30) (idx34) : RM (Option (Val × Val))) (rt37) = .ok none rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (call17) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt11 rt12 rt16 rt18 rt20 rt21 rt24 rt25 rt29 rt32 rt35 rt37 rt38 rt42 rt43 : Rt) (arg1 m2 self3 call4 g6 arg0 a9 res10 m13 self14 call15 call17 arg2 a22 res23 m26 self27 call28 it30 idx31 item33 idx34 m39 self40 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "list" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 26 (a9) (.bool true) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.getMethod ctx (res10) "get" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m13) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call4, .ref (rt12).heap.size]) [] ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g6) (rt16) = .ok none (rt16)) →
    (isFunction (g6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt18) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "types_map_inv" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (a22) (.bool false) (rt21) = .ok res23 rt24) →
    (∀ ctx, om.getMethod ctx (res23) "get" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok none ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) })) →
    (isFunction (m26) ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok false ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [call4, .ref (rt25).heap.size]) [] ({ rt25 with heap := (rt25).heap.push (.list ([] : List Val).toArray) }) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call28) : RM (List Val)) (rt29) = .ok [it30, idx31] rt32) →
    (∀ e, (virtualNext e (it30) (idx31) : RM (Option (Val × Val))) (rt32) = .ok (some (item33, idx34)) rt35) →
    (4 < f.fast.size) →
    (∀ ctx, om.contains ctx (call17) (item33) (rt35) = .ok false rt37) →
    (∀ ctx, om.getMethod ctx (call17) "append" (rt37) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [item33]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ((rt42).pendingExc = .null) →
    (∀ e, (virtualNext e (it30) (idx34) : RM (Option (Val × Val))) (rt42) = .ok none rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (call17) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 })

theorem w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_wp : w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_spec := by
  unfold w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17h-Lib-gzip-py-GzipFile--init-write"
    pyFile := "Lib/gzip.py"
    pyFns := ["GzipFile._init_write"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=a20f920b1ff500bf)."
    source := "Lib/gzip.py:GzipFile._init_write"
    status := .proven
    prop := ``w17h_Lib_gzip_py_GzipFile__init_write_spec
    thm := some ``w17h_Lib_gzip_py_GzipFile__init_write_wp },
  { id := "bytecode-wp-w17h-Lib-gzip-py-GzipFile--close"
    pyFile := "Lib/gzip.py"
    pyFns := ["GzipFile._close"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=15cd63147c462973)."
    source := "Lib/gzip.py:GzipFile._close"
    status := .proven
    prop := ``w17h_Lib_gzip_py_GzipFile__close_spec
    thm := some ``w17h_Lib_gzip_py_GzipFile__close_wp },
  { id := "bytecode-wp-w17h-Lib-gzip-py--GzipReader--rewind"
    pyFile := "Lib/gzip.py"
    pyFns := ["_GzipReader._rewind"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1c84e6d545e1ce0c)."
    source := "Lib/gzip.py:_GzipReader._rewind"
    status := .proven
    prop := ``w17h_Lib_gzip_py__GzipReader__rewind_spec
    thm := some ``w17h_Lib_gzip_py__GzipReader__rewind_wp },
  { id := "bytecode-wp-w17h-Lib-bz2-py-BZ2File---init--"
    pyFile := "Lib/bz2.py"
    pyFns := ["BZ2File.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 1 paths, sha256=a441bef90a882b76)."
    source := "Lib/bz2.py:BZ2File.__init__"
    status := .proven
    prop := ``w17h_Lib_bz2_py_BZ2File___init___spec
    thm := some ``w17h_Lib_bz2_py_BZ2File___init___wp },
  { id := "bytecode-wp-w17h-Lib-bz2-py-BZ2File-readline"
    pyFile := "Lib/bz2.py"
    pyFns := ["BZ2File.readline"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 4 paths, sha256=7a92e265930db6b2)."
    source := "Lib/bz2.py:BZ2File.readline"
    status := .proven
    prop := ``w17h_Lib_bz2_py_BZ2File_readline_spec
    thm := some ``w17h_Lib_bz2_py_BZ2File_readline_wp },
  { id := "bytecode-wp-w17h-Lib-bz2-py-BZ2File-readlines"
    pyFile := "Lib/bz2.py"
    pyFns := ["BZ2File.readlines"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 4 paths, sha256=7a92e265930db6b2)."
    source := "Lib/bz2.py:BZ2File.readlines"
    status := .proven
    prop := ``w17h_Lib_bz2_py_BZ2File_readlines_spec
    thm := some ``w17h_Lib_bz2_py_BZ2File_readlines_wp },
  { id := "bytecode-wp-w17h-Lib-bz2-py-BZ2File-write"
    pyFile := "Lib/bz2.py"
    pyFns := ["BZ2File.write"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=b491e96dde13d62d)."
    source := "Lib/bz2.py:BZ2File.write"
    status := .proven
    prop := ``w17h_Lib_bz2_py_BZ2File_write_spec
    thm := some ``w17h_Lib_bz2_py_BZ2File_write_wp },
  { id := "bytecode-wp-w17h-Lib-lzma-py-LZMAFile---init--"
    pyFile := "Lib/lzma.py"
    pyFns := ["LZMAFile.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 4 paths, sha256=6ca24b732a633160)."
    source := "Lib/lzma.py:LZMAFile.__init__"
    status := .proven
    prop := ``w17h_Lib_lzma_py_LZMAFile___init___spec
    thm := some ``w17h_Lib_lzma_py_LZMAFile___init___wp },
  { id := "bytecode-wp-w17h-Lib-lzma-py-LZMAFile-write"
    pyFile := "Lib/lzma.py"
    pyFns := ["LZMAFile.write"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=b491e96dde13d62d)."
    source := "Lib/lzma.py:LZMAFile.write"
    status := .proven
    prop := ``w17h_Lib_lzma_py_LZMAFile_write_spec
    thm := some ``w17h_Lib_lzma_py_LZMAFile_write_wp },
  { id := "bytecode-wp-w17h-Lib-hmac-py-HMAC---init--"
    pyFile := "Lib/hmac.py"
    pyFns := ["HMAC.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 4 paths, sha256=ab49eda41e9f35f2)."
    source := "Lib/hmac.py:HMAC.__init__"
    status := .proven
    prop := ``w17h_Lib_hmac_py_HMAC___init___spec
    thm := some ``w17h_Lib_hmac_py_HMAC___init___wp },
  { id := "bytecode-wp-w17h-Lib-hmac-py-digest"
    pyFile := "Lib/hmac.py"
    pyFns := ["digest"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 8 paths, sha256=1a357235f3f505eb)."
    source := "Lib/hmac.py:digest"
    status := .proven
    prop := ``w17h_Lib_hmac_py_digest_spec
    thm := some ``w17h_Lib_hmac_py_digest_wp },
  { id := "bytecode-wp-w17h-Lib-uuid-py-getnode"
    pyFile := "Lib/uuid.py"
    pyFns := ["getnode"]
    statement := "Certified bytecode WP with E37 blind external spec (10/12 non-trivial mutants killed, 4 paths, sha256=aaa39d3512e100ba)."
    source := "Lib/uuid.py:getnode"
    status := .proven
    prop := ``w17h_Lib_uuid_py_getnode_spec
    thm := some ``w17h_Lib_uuid_py_getnode_wp },
  { id := "bytecode-wp-w17h-Lib-uuid-py-uuid4"
    pyFile := "Lib/uuid.py"
    pyFns := ["uuid4"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=b28b60b786b8c90b)."
    source := "Lib/uuid.py:uuid4"
    status := .proven
    prop := ``w17h_Lib_uuid_py_uuid4_spec
    thm := some ``w17h_Lib_uuid_py_uuid4_wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-IncrementalEncoder---init--"
    pyFile := "Lib/codecs.py"
    pyFns := ["IncrementalEncoder.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=9c5a8a1c627c3c9b)."
    source := "Lib/codecs.py:IncrementalEncoder.__init__"
    status := .proven
    prop := ``w17h_Lib_codecs_py_IncrementalEncoder___init___spec
    thm := some ``w17h_Lib_codecs_py_IncrementalEncoder___init___wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-IncrementalDecoder---init--"
    pyFile := "Lib/codecs.py"
    pyFns := ["IncrementalDecoder.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/codecs.py:IncrementalDecoder.__init__"
    status := .proven
    prop := ``w17h_Lib_codecs_py_IncrementalDecoder___init___spec
    thm := some ``w17h_Lib_codecs_py_IncrementalDecoder___init___wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-StreamWriter---init--"
    pyFile := "Lib/codecs.py"
    pyFns := ["StreamWriter.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7f893144c6de6ce7)."
    source := "Lib/codecs.py:StreamWriter.__init__"
    status := .proven
    prop := ``w17h_Lib_codecs_py_StreamWriter___init___spec
    thm := some ``w17h_Lib_codecs_py_StreamWriter___init___wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-StreamReader---init--"
    pyFile := "Lib/codecs.py"
    pyFns := ["StreamReader.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=e9f6fd1e8efc0a53)."
    source := "Lib/codecs.py:StreamReader.__init__"
    status := .proven
    prop := ``w17h_Lib_codecs_py_StreamReader___init___spec
    thm := some ``w17h_Lib_codecs_py_StreamReader___init___wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-StreamReader-reset"
    pyFile := "Lib/codecs.py"
    pyFns := ["StreamReader.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=cb5ad77ede61b098)."
    source := "Lib/codecs.py:StreamReader.reset"
    status := .proven
    prop := ``w17h_Lib_codecs_py_StreamReader_reset_spec
    thm := some ``w17h_Lib_codecs_py_StreamReader_reset_wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-StreamReaderWriter---init--"
    pyFile := "Lib/codecs.py"
    pyFns := ["StreamReaderWriter.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5e20b0e04ab273a1)."
    source := "Lib/codecs.py:StreamReaderWriter.__init__"
    status := .proven
    prop := ``w17h_Lib_codecs_py_StreamReaderWriter___init___spec
    thm := some ``w17h_Lib_codecs_py_StreamReaderWriter___init___wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-StreamRecoder---init--"
    pyFile := "Lib/codecs.py"
    pyFns := ["StreamRecoder.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=af30694984674132)."
    source := "Lib/codecs.py:StreamRecoder.__init__"
    status := .proven
    prop := ``w17h_Lib_codecs_py_StreamRecoder___init___spec
    thm := some ``w17h_Lib_codecs_py_StreamRecoder___init___wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-EncodedFile"
    pyFile := "Lib/codecs.py"
    pyFns := ["EncodedFile"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 4 paths, sha256=46a30d5046b1a503)."
    source := "Lib/codecs.py:EncodedFile"
    status := .proven
    prop := ``w17h_Lib_codecs_py_EncodedFile_spec
    thm := some ``w17h_Lib_codecs_py_EncodedFile_wp },
  { id := "bytecode-wp-w17h-Lib-codecs-py-make-encoding-map"
    pyFile := "Lib/codecs.py"
    pyFns := ["make_encoding_map"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=eb99d8dea7dc465b)."
    source := "Lib/codecs.py:make_encoding_map"
    status := .proven
    prop := ``w17h_Lib_codecs_py_make_encoding_map_spec
    thm := some ``w17h_Lib_codecs_py_make_encoding_map_wp },
  { id := "bytecode-wp-w17h-Lib-locale-py--group"
    pyFile := "Lib/locale.py"
    pyFns := ["_group"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 9 paths, sha256=49df35ac133e3b70)."
    source := "Lib/locale.py:_group"
    status := .proven
    prop := ``w17h_Lib_locale_py__group_spec
    thm := some ``w17h_Lib_locale_py__group_wp },
  { id := "bytecode-wp-w17h-Lib-locale-py-setlocale"
    pyFile := "Lib/locale.py"
    pyFns := ["setlocale"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 4 paths, sha256=151b4bd4b1505f76)."
    source := "Lib/locale.py:setlocale"
    status := .proven
    prop := ``w17h_Lib_locale_py_setlocale_spec
    thm := some ``w17h_Lib_locale_py_setlocale_wp },
  { id := "bytecode-wp-w17h-Lib-locale-py-getpreferredencoding"
    pyFile := "Lib/locale.py"
    pyFns := ["getpreferredencoding"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 7 paths, sha256=73690f2d56b779b8)."
    source := "Lib/locale.py:getpreferredencoding"
    status := .proven
    prop := ``w17h_Lib_locale_py_getpreferredencoding_spec
    thm := some ``w17h_Lib_locale_py_getpreferredencoding_wp },
  { id := "bytecode-wp-w17h-Lib-zoneinfo--tzpath-py--parse-python-tzpath"
    pyFile := "Lib/zoneinfo/_tzpath.py"
    pyFns := ["_parse_python_tzpath"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 2 paths, sha256=e813cae5ec0e806c)."
    source := "Lib/zoneinfo/_tzpath.py:_parse_python_tzpath"
    status := .proven
    prop := ``w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_spec
    thm := some ``w17h_Lib_zoneinfo__tzpath_py__parse_python_tzpath_wp },
  { id := "bytecode-wp-w17h-Lib-zoneinfo--tzpath-py-find-tzfile"
    pyFile := "Lib/zoneinfo/_tzpath.py"
    pyFns := ["find_tzfile"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 4 paths, sha256=0a4e2b8e66a577d4)."
    source := "Lib/zoneinfo/_tzpath.py:find_tzfile"
    status := .proven
    prop := ``w17h_Lib_zoneinfo__tzpath_py_find_tzfile_spec
    thm := some ``w17h_Lib_zoneinfo__tzpath_py_find_tzfile_wp },
  { id := "bytecode-wp-w17h-Lib-mimetypes-py-MimeTypes-add-type"
    pyFile := "Lib/mimetypes.py"
    pyFns := ["MimeTypes.add_type"]
    statement := "Certified bytecode WP with E37 blind external spec (8/10 non-trivial mutants killed, 10 paths, sha256=87aebc0cd3f26dcb)."
    source := "Lib/mimetypes.py:MimeTypes.add_type"
    status := .proven
    prop := ``w17h_Lib_mimetypes_py_MimeTypes_add_type_spec
    thm := some ``w17h_Lib_mimetypes_py_MimeTypes_add_type_wp },
  { id := "bytecode-wp-w17h-Lib-mimetypes-py-MimeTypes-guess-type"
    pyFile := "Lib/mimetypes.py"
    pyFns := ["MimeTypes.guess_type"]
    statement := "Certified bytecode WP with E37 blind external spec (10/16 non-trivial mutants killed, 2 paths, sha256=0819a268cb553d3f)."
    source := "Lib/mimetypes.py:MimeTypes.guess_type"
    status := .proven
    prop := ``w17h_Lib_mimetypes_py_MimeTypes_guess_type_spec
    thm := some ``w17h_Lib_mimetypes_py_MimeTypes_guess_type_wp },
  { id := "bytecode-wp-w17h-Lib-mimetypes-py-MimeTypes-guess-all-extensions"
    pyFile := "Lib/mimetypes.py"
    pyFns := ["MimeTypes.guess_all_extensions"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 5 paths, sha256=8bbbc32a974dc96d)."
    source := "Lib/mimetypes.py:MimeTypes.guess_all_extensions"
    status := .proven
    prop := ``w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_spec
    thm := some ``w17h_Lib_mimetypes_py_MimeTypes_guess_all_extensions_wp }
]

end PyLean.Bytecode.Wave17h
