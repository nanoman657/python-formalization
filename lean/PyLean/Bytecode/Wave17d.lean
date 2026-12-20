import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17d): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17d

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_code : Code :=
{
  name := "getatom"
  qualname := "AddrlistClass.getatom"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Parse an RFC 2822 atom.\n\nOptional atomends specifies a different set of end token delimiters\n(the default is to use self.atomends).  This is used e.g. in\ngetphraselist() since phrase endings must not include the '.' (which\nis legal in phrases)."]
  names := #["atomends", "pos", "len", "field", "append", "EMPTYSTRING", "join"]
  localsplusnames := #["self", "atomends", "atomlist"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .BUILD_LIST, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 107 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 71 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 142 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "atomends" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "pos" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([.str ""] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 22 } (ev1) (rt2)))

theorem w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_wp : w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_spec := by
  unfold w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email__parseaddr_py_AddressList___add___code (k_1 : Val) : Code :=
{
  name := "__add__"
  qualname := "AddressList.__add__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none, k_1]
  names := #["AddressList", "addresslist", "append"]
  localsplusnames := #["self", "other", "newaddr", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email__parseaddr_py_AddressList___add___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___add___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt10 rt14 rt15 : Rt) (k_1 g1 call3 arg0 a6 res7 arg1 a11 it12 idx13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___add___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.none]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (k_1) (rt5) = .ok res7 rt8) →
    (∀ ctx, om.setAttr ctx (call3) "addresslist" (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" (rt9) = .ok a11 rt10) →
    (∀ e c, (getIterStack e c (a11) : RM (List Val)) (rt10) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call3) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt10 rt14 rt17 rt18 rt21 rt22 : Rt) (k_1 g1 call3 arg0 a6 res7 arg1 a11 it12 idx13 item15 idx16 a19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___add___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.none]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (k_1) (rt5) = .ok res7 rt8) →
    (∀ ctx, om.setAttr ctx (call3) "addresslist" (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" (rt9) = .ok a11 rt10) →
    (∀ e c, (getIterStack e c (a11) : RM (List Val)) (rt10) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok (some (item15, idx16)) rt17) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.contains ctx (a19) (item15) (rt18) = .ok true rt21) →
    ((rt21).pendingExc = .null) →
    (∀ e, (virtualNext e (it12) (idx16) : RM (Option (Val × Val))) (rt21) = .ok none rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call3) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt10 rt14 rt17 rt18 rt21 rt22 rt24 rt28 rt29 : Rt) (k_1 g1 call3 arg0 a6 res7 arg1 a11 it12 idx13 item15 idx16 a19 a23 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___add___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.none]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (k_1) (rt5) = .ok res7 rt8) →
    (∀ ctx, om.setAttr ctx (call3) "addresslist" (res7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" (rt9) = .ok a11 rt10) →
    (∀ e c, (getIterStack e c (a11) : RM (List Val)) (rt10) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok (some (item15, idx16)) rt17) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.contains ctx (a19) (item15) (rt18) = .ok false rt21) →
    (∀ ctx, om.getAttr ctx (call3) "addresslist" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "append" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [item15]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ((rt28).pendingExc = .null) →
    (∀ e, (virtualNext e (it12) (idx16) : RM (Option (Val × Val))) (rt28) = .ok none rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call3) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w17d_Lib_email__parseaddr_py_AddressList___add___wp : w17d_Lib_email__parseaddr_py_AddressList___add___spec := by
  unfold w17d_Lib_email__parseaddr_py_AddressList___add___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email__parseaddr_py_AddressList___iadd___code : Code :=
{
  name := "__iadd__"
  qualname := "AddressList.__iadd__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["addresslist", "append"]
  localsplusnames := #["self", "other", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email__parseaddr_py_AddressList___iadd___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___iadd___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg1 a2 it3 idx4 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___iadd___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt12 rt13 : Rt) (arg1 a2 it3 idx4 item6 idx7 arg0 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___iadd___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (item6) (rt9) = .ok true rt12) →
    ((rt12).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt12) = .ok none rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (arg0) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt12 rt13 rt15 rt19 rt20 : Rt) (arg1 a2 it3 idx4 item6 idx7 arg0 a10 a14 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___iadd___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (item6) (rt9) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "append" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [item6]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (arg0) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17d_Lib_email__parseaddr_py_AddressList___iadd___wp : w17d_Lib_email__parseaddr_py_AddressList___iadd___spec := by
  unfold w17d_Lib_email__parseaddr_py_AddressList___iadd___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email__parseaddr_py_AddressList___sub___code : Code :=
{
  name := "__sub__"
  qualname := "AddressList.__sub__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["AddressList", "addresslist", "append"]
  localsplusnames := #["self", "other", "newaddr", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email__parseaddr_py_AddressList___sub___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___sub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt10 : Rt) (g1 call3 arg0 a6 it7 idx8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___sub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.none]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt4) = .ok a6 rt5) →
    (∀ e c, (getIterStack e c (a6) : RM (List Val)) (rt5) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call3) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt13 rt16 rt17 : Rt) (g1 call3 arg0 a6 it7 idx8 item10 idx11 arg1 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___sub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.none]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt4) = .ok a6 rt5) →
    (∀ e c, (getIterStack e c (a6) : RM (List Val)) (rt5) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.contains ctx (a14) (item10) (rt13) = .ok true rt16) →
    ((rt16).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call3) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt13 rt16 rt17 rt19 rt23 rt24 : Rt) (g1 call3 arg0 a6 it7 idx8 item10 idx11 arg1 a14 a18 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___sub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "AddressList" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.none]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt4) = .ok a6 rt5) →
    (∀ e c, (getIterStack e c (a6) : RM (List Val)) (rt5) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.contains ctx (a14) (item10) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (call3) "addresslist" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "append" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [item10]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ((rt23).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call3) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w17d_Lib_email__parseaddr_py_AddressList___sub___wp : w17d_Lib_email__parseaddr_py_AddressList___sub___spec := by
  unfold w17d_Lib_email__parseaddr_py_AddressList___sub___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email__parseaddr_py_AddressList___isub___code : Code :=
{
  name := "__isub__"
  qualname := "AddressList.__isub__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["addresslist", "remove"]
  localsplusnames := #["self", "other", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email__parseaddr_py_AddressList___isub___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___isub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg1 a2 it3 idx4 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___isub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt12 rt13 rt15 rt19 rt20 : Rt) (arg1 a2 it3 idx4 item6 idx7 arg0 a10 a14 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___isub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (item6) (rt9) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "remove" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [item6]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (arg0) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt12 rt13 : Rt) (arg1 a2 it3 idx4 item6 idx7 arg0 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__parseaddr_py_AddressList___isub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addresslist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "addresslist" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (item6) (rt9) = .ok false rt12) →
    ((rt12).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt12) = .ok none rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (arg0) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17d_Lib_email__parseaddr_py_AddressList___isub___wp : w17d_Lib_email__parseaddr_py_AddressList___isub___spec := by
  unfold w17d_Lib_email__parseaddr_py_AddressList___isub___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email__policybase_py__PolicyBase___init___code : Code :=
{
  name := "__init__"
  qualname := "_PolicyBase.__init__"
  flags := 201326603
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 1
  stacksize := 8
  consts := #[.str "Create new Policy, possibly overriding some defaults.\n\nSee class docstring for a list of overridable attributes.\n\n", .str "{!r} is an invalid keyword argument for {}"]
  names := #["items", "hasattr", "super", "_PolicyBase", "__setattr__", "TypeError", "format", "__class__", "__name__"]
  localsplusnames := #["self", "kw", "name", "value", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 87 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email__policybase_py__PolicyBase___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__policybase_py__PolicyBase___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "items" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt10 rt11 : Rt) (cf2 arg1 m4 self5 call6 it8 idx9 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__policybase_py__PolicyBase___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "items" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt10 rt13 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt33 : Rt) (cf2 arg1 m4 self5 call6 it8 idx9 item11 idx12 u14 u15 g17 arg0 call19 g23 g25 sup27 sa29 call31 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__policybase_py__PolicyBase___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "items" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (∀ ctx, (unpackIterable om ctx (item11) 2 none : RM (List Val)) (rt13) = .ok [u14, u15] rt16) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "hasattr" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg0, u14]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "super" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_PolicyBase" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.call ctx (g23) [g25, arg0] [] (rt26) = .ok sup27 rt28) →
    (∀ ctx, om.getAttr ctx (sup27) "__setattr__" (rt28) = .ok sa29 rt30) →
    (methodParts (sa29) (rt30) = .ok none (rt30)) →
    (isFunction (sa29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (sa29) (withSelf (.null) [u14, u15]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ((rt32).pendingExc = .null) →
    (∀ e, (virtualNext e (it8) (idx12) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt10 rt13 rt16 rt18 rt20 rt22 rt24 rt25 rt28 rt30 rt33 rt35 rt37 : Rt) (cf2 arg1 m4 self5 call6 it8 idx9 item11 idx12 u14 u15 g17 arg0 call19 g23 m26 self27 a29 a31 call32 call34 ev36 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email__policybase_py__PolicyBase___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "items" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (∀ ctx, (unpackIterable om ctx (item11) 2 none : RM (List Val)) (rt13) = .ok [u14, u15] rt16) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "hasattr" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg0, u14]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "TypeError" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getMethod ctx (.str "{!r} is an invalid keyword argument for {}") "format" (rt24) = .ok (m26, self27) rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt25) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (a29) "__name__" (rt28) = .ok a31 rt30) →
    (methodParts (m26) (rt30) = .ok none (rt30)) →
    (isFunction (m26) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [u14, a31]) [] (rt30) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (methodParts (g23) (rt33) = .ok none (rt33)) →
    (isFunction (g23) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [call32]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call34) (Val.null) (rt35) = .error (.exc ev36) rt37) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .error (.exc (ev36)) (excFinalRt P { f with instrPtr := 108 } (ev36) (rt37)))

theorem w17d_Lib_email__policybase_py__PolicyBase___init___wp : w17d_Lib_email__policybase_py__PolicyBase___init___spec := by
  unfold w17d_Lib_email__policybase_py__PolicyBase___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_base64mime_py_body_encode_code (k_1 : Val) (k_3 : Val) : Code :=
{
  name := "body_encode"
  qualname := "body_encode"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Encode a string with base64.\n\nEach line will be wrapped at, at most, maxlinelen characters (defaults to\n76 characters).\n\nEach line of encoded text will end with eol, which defaults to \"\\n\".  Set\nthis to \"\\r\\n\" if you will be using the result of this function directly\nin an email.\n", k_1, .str "ascii", k_3]
  names := #["b2a_base64", "decode", "NL", "replace"]
  localsplusnames := #["s", "maxlinelen", "eol", "enc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_base64mime_py_body_encode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_base64mime_py_body_encode_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_3 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_base64mime_py_body_encode_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.str "") { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt10 rt14 : Rt) (k_1 k_3 arg0 arg2 g5 callkw8 m11 self12 call13 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_base64mime_py_body_encode_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.isTrue ctx (arg2) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "b2a_base64" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_1) (rt6) = .ok kw7 (rt6)) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0, .bool false]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callkw8) "decode" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.str "ascii"]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_base64mime_py_body_encode_wp : w17d_Lib_email_base64mime_py_body_encode_spec := by
  unfold w17d_Lib_email_base64mime_py_body_encode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_charset_py_Charset_body_encode_code : Code :=
{
  name := "body_encode"
  qualname := "Charset.body_encode"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Body-encode a string by converting it first to bytes.\n\nThe type of encoding (base64 or quoted-printable) will be based on\nself.body_encoding.  If body_encoding is None, we assume the\noutput charset is a 7bit encoding, so re-encoding the decoded\nstring using the ascii codec produces the correct string version\nof the content.\n", .str "latin1", .str "ascii"]
  names := #["body_encoding", "BASE64", "isinstance", "str", "encode", "output_charset", "email", "base64mime", "body_encode", "QP", "decode", "quoprimime"]
  localsplusnames := #["self", "string"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 98 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_charset_py_Charset_body_encode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (arg1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt21 rt23 rt24 rt26 rt30 : Rt) (arg1 arg0 a4 g5 g7 g9 call11 m16 self17 a19 call20 g22 a25 m27 self28 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "BASE64" r = .ok g5 { r with rt := rt6 }) →
    (((((if pyIs (rt6) (a4) (g5) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "str" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "output_charset" (rt15) = .ok a19 rt18) →
    (methodParts (m16) (rt18) = .ok none (rt18)) →
    (isFunction (m16) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [a19]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "email" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (g22) "base64mime" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "body_encode" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [call20]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (call29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt19 rt23 : Rt) (arg1 arg0 a4 g5 g7 g9 call11 g15 a18 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "BASE64" r = .ok g5 { r with rt := rt6 }) →
    (((((if pyIs (rt6) (a4) (g5) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "str" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "email" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "base64mime" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "body_encode" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg1]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt25 rt26 rt30 rt32 rt33 rt35 rt39 : Rt) (arg1 arg0 a4 g5 a8 g9 g11 g13 call15 m20 self21 a23 call24 m27 self28 call29 g31 a34 m36 self37 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "BASE64" r = .ok g5 { r with rt := rt6 }) →
    (((((if pyIs (rt6) (a4) (g5) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "QP" r = .ok g9 { r with rt := rt10 }) →
    (((((if pyIs (rt10) (a8) (g9) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "isinstance" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "str" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, g13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "output_charset" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call24) "decode" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "latin1"]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "email" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (g31) "quoprimime" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getMethod ctx (a34) "body_encode" (rt33) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [call29]) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (call38) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt18 rt19 rt23 rt25 rt26 rt28 rt32 : Rt) (arg1 arg0 a4 g5 a8 g9 g11 g13 call15 m20 self21 call22 g24 a27 m29 self30 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "BASE64" r = .ok g5 { r with rt := rt6 }) →
    (((((if pyIs (rt6) (a4) (g5) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "QP" r = .ok g9 { r with rt := rt10 }) →
    (((((if pyIs (rt10) (a8) (g9) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "isinstance" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "str" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, g13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    (∀ ctx, om.getMethod ctx (arg1) "decode" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [.str "latin1"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "email" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (g24) "quoprimime" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "body_encode" (rt26) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [call22]) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt25 rt26 rt30 : Rt) (arg1 arg0 a4 g5 a8 g9 g11 g13 call15 m20 self21 a23 call24 m27 self28 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "BASE64" r = .ok g5 { r with rt := rt6 }) →
    (((((if pyIs (rt6) (a4) (g5) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "QP" r = .ok g9 { r with rt := rt10 }) →
    (((((if pyIs (rt10) (a8) (g9) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "isinstance" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "str" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, g13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "output_charset" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call24) "decode" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "ascii"]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 rt18 : Rt) (arg1 arg0 a4 g5 a8 g9 g11 g13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_charset_py_Charset_body_encode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "BASE64" r = .ok g5 { r with rt := rt6 }) →
    (((((if pyIs (rt6) (a4) (g5) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "body_encoding" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "QP" r = .ok g9 { r with rt := rt10 }) →
    (((((if pyIs (rt10) (a8) (g9) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "isinstance" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "str" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, g13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (arg1) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_charset_py_Charset_body_encode_wp : w17d_Lib_email_charset_py_Charset_body_encode_spec := by
  unfold w17d_Lib_email_charset_py_Charset_body_encode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_encoders_py_encode_7or8bit_code (k_1 : Val) : Code :=
{
  name := "encode_7or8bit"
  qualname := "encode_7or8bit"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set the Content-Transfer-Encoding header to 7bit or 8bit.", k_1, .str "7bit", .str "Content-Transfer-Encoding", .str "ascii", .str "8bit"]
  names := #["get_payload", "decode", "UnicodeError"]
  localsplusnames := #["msg", "orig"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[160, 17, 56, 0, 184, 16, 65, 12, 3, 193, 11, 1, 65, 12, 3]
}

def w17d_Lib_email_encoders_py_encode_7or8bit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_encoders_py_encode_7or8bit_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_payload" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt6 rt7 : Rt) (k_1 arg0 m2 self3 callkw5 : Val) (kw4 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_encoders_py_encode_7or8bit_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_payload" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (kwNames (k_1) (rt1) = .ok kw4 (rt1)) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.bool true]) kw4 (rt1) = .ok callkw5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (callkw5 = .none) →
    (∀ ctx, om.setItem ctx (arg0) (.str "Content-Transfer-Encoding") (.str "7bit") (rt6) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt6 rt7 rt11 rt12 : Rt) (k_1 arg0 m2 self3 callkw5 m8 self9 call10 : Val) (kw4 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_encoders_py_encode_7or8bit_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_payload" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (kwNames (k_1) (rt1) = .ok kw4 (rt1)) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.bool true]) kw4 (rt1) = .ok callkw5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (callkw5 ≠ .none) →
    (∀ ctx, om.getMethod ctx (callkw5) "decode" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [.str "ascii"]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setItem ctx (arg0) (.str "Content-Transfer-Encoding") (.str "7bit") (rt11) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_encoders_py_encode_7or8bit_wp : w17d_Lib_email_encoders_py_encode_7or8bit_spec := by
  unfold w17d_Lib_email_encoders_py_encode_7or8bit_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_errors_py_MessageDefect___init___code : Code :=
{
  name := "__init__"
  qualname := "MessageDefect.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.none]
  names := #["super", "__init__", "line"]
  localsplusnames := #["self", "line", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_errors_py_MessageDefect___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_errors_py_MessageDefect___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (arg1 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "line" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 23 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 : Rt) (cf2 arg1 arg0 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_errors_py_MessageDefect___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (arg1 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "line" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_errors_py_MessageDefect___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 : Rt) (cf2 arg1 g3 dv5 arg0 sup7 sa9 call11 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_errors_py_MessageDefect___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "line" (arg1) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_errors_py_MessageDefect___init___wp : w17d_Lib_email_errors_py_MessageDefect___init___spec := by
  unfold w17d_Lib_email_errors_py_MessageDefect___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_feedparser_py_FeedParser___init___code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "__init__"
  qualname := "FeedParser.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "_factory is called with no arguments to create a new message obj\n\nThe policy keyword specifies a policy object that controls a number of\naspects of the parser's operation.  The default policy maintains\nbackward compatibility.\n\n", k_1, k_2]
  names := #["policy", "_old_style_factory", "message_factory", "email.message", "Message", "_factory", "TypeError", "BufferedSubFile", "_input", "_msgstack", "_parsegen", "__next__", "_parse", "_cur", "_last", "_headersonly"]
  localsplusnames := #["self", "_factory", "policy", "Message"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .IMPORT_NAME, arg := 14 }, { op := .IMPORT_FROM, arg := 4 }, { op := .STORE_FAST, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 44 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 26 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 96 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 7, 19, 66, 38, 0, 194, 38, 18, 66, 59, 3, 194, 58, 1, 66, 59, 3]
}

def w17d_Lib_email_feedparser_py_FeedParser___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_feedparser_py_FeedParser___init___code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt8 rt10 rt12 rt13 rt14 rt15 rt19 rt20 rt22 rt23 rt24 rt25 : Rt) (k_1 k_2 arg2 arg0 arg1 a5 callkw7 g9 call11 m16 self17 call18 a21 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_feedparser_py_FeedParser___init___code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_old_style_factory" (.bool false) (rt1) = .ok () rt2) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_factory" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "policy" (rt3) = .ok a5 rt4) →
    (kwNames (k_2) (rt4) = .ok kw6 (rt4)) →
    (methodParts (arg1) (rt4) = .ok none (rt4)) →
    (isFunction (arg1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [a5]) kw6 (rt4) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "BufferedSubFile" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_input" (call11) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_msgstack" (.ref (rt13).heap.size) ({ rt13 with heap := (rt13).heap.push (.list ([] : List Val).toArray) }) = .ok () rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "_parsegen" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call18) "__next__" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_parse" (a21) (rt20) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "_cur" (.none) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_last" (.none) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_headersonly" (.bool false) (rt24) = .ok () rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt6 rt8 rt9 rt11 rt13 rt14 rt15 rt16 rt20 rt21 rt23 rt24 rt25 rt26 : Rt) (k_1 k_2 arg2 arg0 arg1 a4 mod5 impv7 g10 call12 m17 self18 call19 a22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_feedparser_py_FeedParser___init___code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_old_style_factory" (.bool false) (rt1) = .ok () rt2) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg2) "message_factory" (rt2) = .ok a4 rt3) →
    (a4 = .none) →
    (∀ ctx (fr : Frame), om.importName ctx fr "email.message" (k_1) (Val.int 0) (rt3) = .ok mod5 rt6) →
    ((om.isLazyImport (mod5) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.importFrom ctx (mod5) "Message" (rt6) = .ok impv7 rt8) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_factory" (impv7) (rt8) = .ok () rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "BufferedSubFile" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_input" (call12) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_msgstack" (.ref (rt14).heap.size) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok () rt15) →
    (∀ ctx, om.getMethod ctx (arg0) "_parsegen" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call19) "__next__" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_parse" (a22) (rt21) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_cur" (.none) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_last" (.none) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_headersonly" (.bool false) (rt25) = .ok () rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt7 rt9 rt11 rt12 rt13 rt14 rt18 rt19 rt21 rt22 rt23 rt24 : Rt) (k_1 k_2 arg2 arg0 arg1 a4 a6 g8 call10 m15 self16 call17 a20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_feedparser_py_FeedParser___init___code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_old_style_factory" (.bool false) (rt1) = .ok () rt2) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg2) "message_factory" (rt2) = .ok a4 rt3) →
    (a4 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg2) "message_factory" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_factory" (a6) (rt5) = .ok () rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "BufferedSubFile" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) []) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_input" (call10) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_msgstack" (.ref (rt12).heap.size) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok () rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "_parsegen" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call17) "__next__" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_parse" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_cur" (.none) (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "_last" (.none) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_headersonly" (.bool false) (rt23) = .ok () rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_feedparser_py_FeedParser___init___wp : w17d_Lib_email_feedparser_py_FeedParser___init___spec := by
  unfold w17d_Lib_email_feedparser_py_FeedParser___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_feedparser_py_BytesFeedParser_feed_code : Code :=
{
  name := "feed"
  qualname := "BytesFeedParser.feed"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 6
  consts := #[.str "ascii", .str "surrogateescape"]
  names := #["super", "feed", "decode"]
  localsplusnames := #["self", "data", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_feedparser_py_BytesFeedParser_feed_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_feedparser_py_BytesFeedParser_feed_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt11 rt15 rt17 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg1 m12 self13 call14 call16 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_feedparser_py_BytesFeedParser_feed_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "feed" (rt8) = .ok sa9 rt10) →
    (∀ ctx, om.getMethod ctx (arg1) "decode" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "ascii", .str "surrogateescape"]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (sa9) (rt15) = .ok none (rt15)) →
    (isFunction (sa9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_feedparser_py_BytesFeedParser_feed_wp : w17d_Lib_email_feedparser_py_BytesFeedParser_feed_spec := by
  unfold w17d_Lib_email_feedparser_py_BytesFeedParser_feed_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_generator_py_Generator___init___code : Code :=
{
  name := "__init__"
  qualname := "Generator.__init__"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Create the generator for message flattening.\n\noutfp is the output file-like object for writing the message to.  It\nmust have a write() method.\n\nOptional mangle_from_ is a flag that, when True (the default if policy\nis not set), escapes From_ lines in the body of the message by putting\na '>' in front of them.\n\nOptional maxheaderlen specifies the longest length for a non-continued\nheader.  When a header line is longer (in characters, with tabs\nexpanded to 8 spaces) than maxheaderlen, the header will split as\ndefined in the Header class.  Set maxheaderlen to zero to disable\nheader wrapping.  The default is 78, as recommended (but not required)\nby RFC 5322 section 2.1.1.\n\nThe policy keyword specifies a policy object that controls a number of\naspects of the generator's operation.  If no policy is specified,\nthe policy associated with the Message object passed to the\nflatten method is used.\n\n"]
  names := #["mangle_from_", "_fp", "_mangle_from_", "maxheaderlen", "policy"]
  localsplusnames := #["self", "outfp", "mangle_from_", "maxheaderlen", "policy"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .JUMP_FORWARD, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_generator_py_Generator___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_Generator___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 25 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 : Rt) (arg2 arg1 arg0 arg3 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_Generator___init___code) →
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
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_mangle_from_" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "maxheaderlen" (arg3) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg4) (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg4 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_Generator___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    (arg2 = .none) →
    (arg4 = .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 25 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 : Rt) (arg2 arg4 arg1 arg0 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_Generator___init___code) →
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
    (arg2 = .none) →
    (arg4 = .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_mangle_from_" (.bool true) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "maxheaderlen" (arg3) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg4) (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_Generator___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    (arg2 = .none) →
    (arg4 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg4) "mangle_from_" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt5 rt6 : Rt) (arg2 arg4 a2 arg1 arg0 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_Generator___init___code) →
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
    (arg2 = .none) →
    (arg4 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg4) "mangle_from_" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_fp" (arg1) (rt1) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_mangle_from_" (a2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "maxheaderlen" (arg3) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg4) (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_generator_py_Generator___init___wp : w17d_Lib_email_generator_py_Generator___init___spec := by
  unfold w17d_Lib_email_generator_py_Generator___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_generator_py_DecodedGenerator___init___code (k_1 : Val) : Code :=
{
  name := "__init__"
  qualname := "DecodedGenerator.__init__"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Like Generator.__init__() except that an additional optional\nargument is allowed.\n\nWalks through all subparts of a message.  If the subpart is of main\ntype 'text', then it prints the decoded payload of the subpart.\n\nOtherwise, fmt is a format string that is used instead of the message\npayload.  fmt is expanded with the following keywords (in\n%(keyword)s format):\n\ntype       : Full MIME type of the non-text part\nmaintype   : Main MIME type of the non-text part\nsubtype    : Sub-MIME type of the non-text part\nfilename   : Filename of the non-text part\ndescription: Description associated with the non-text part\nencoding   : Content transfer encoding of the non-text part\n\nThe default value for fmt is None, meaning\n\n[Non-text (%(type)s) part of message omitted, filename %(filename)s]\n", k_1]
  names := #["Generator", "__init__", "_FMT", "_fmt"]
  localsplusnames := #["self", "outfp", "mangle_from_", "maxheaderlen", "fmt", "policy"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_generator_py_DecodedGenerator___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_DecodedGenerator___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Generator" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt8 rt10 rt11 : Rt) (k_1 g1 m4 self5 arg0 arg1 arg2 arg3 arg5 callkw7 arg4 g9 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_DecodedGenerator___init___code k_1) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Generator" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (kwNames (k_1) (rt3) = .ok kw6 (rt3)) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1, arg2, arg3, arg5]) kw6 (rt3) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    (arg4 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_FMT" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_fmt" (g9) (rt10) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt8 rt9 : Rt) (k_1 g1 m4 self5 arg0 arg1 arg2 arg3 arg5 callkw7 arg4 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_generator_py_DecodedGenerator___init___code k_1) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Generator" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (kwNames (k_1) (rt3) = .ok kw6 (rt3)) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1, arg2, arg3, arg5]) kw6 (rt3) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    (arg4 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_fmt" (arg4) (rt8) = .ok () rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_generator_py_DecodedGenerator___init___wp : w17d_Lib_email_generator_py_DecodedGenerator___init___spec := by
  unfold w17d_Lib_email_generator_py_DecodedGenerator___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_header_py_make_header_code (k_1 : Val) : Code :=
{
  name := "make_header"
  qualname := "make_header"
  flags := 67108867
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Create a Header from a sequence of pairs as returned by decode_header()\n\ndecode_header() takes a header value string and returns a sequence of\npairs of the format (decoded_string, charset) where charset is the string\nname of the character set.\n\nThis function takes one of those sequence of pairs and returns a Header\ninstance.  Optional maxlinelen, header_name, and continuation_ws are as in\nthe Header constructor.\n\nThis function exists for backwards compatibility only, and is not\nrecommended for use in new code.\n", k_1]
  names := #["Header", "isinstance", "Charset", "append"]
  localsplusnames := #["decoded_seq", "maxlinelen", "header_name", "continuation_ws", "h", "s", "charset"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 86 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .POP_JUMP_IF_NONE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_header_py_make_header_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_make_header_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Header" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt9 : Rt) (k_1 g1 arg1 arg2 arg3 callkw4 arg0 it6 idx7 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_make_header_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Header" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2, arg3]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (callkw4) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt11 rt14 rt15 rt19 rt20 : Rt) (k_1 g1 arg1 arg2 arg3 callkw4 arg0 it6 idx7 item9 idx10 u12 u13 m16 self17 call18 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_make_header_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Header" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2, arg3]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (u13 = .none) →
    (∀ ctx, om.getMethod ctx (callkw4) "append" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [u12, u13]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (callkw4) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt23 rt27 rt28 : Rt) (k_1 g1 arg1 arg2 arg3 callkw4 arg0 it6 idx7 item9 idx10 u12 u13 g15 g17 call19 m24 self25 call26 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_make_header_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Header" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2, arg3]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (u13 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "Charset" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [u13, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ ctx, om.getMethod ctx (callkw4) "append" (rt22) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [u12, u13]) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ((rt27).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt27) = .ok none rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (callkw4) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt27 rt31 rt32 : Rt) (k_1 g1 arg1 arg2 arg3 callkw4 arg0 it6 idx7 item9 idx10 u12 u13 g15 g17 call19 g23 call25 m28 self29 call30 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_make_header_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Header" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2, arg3]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (u13 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "Charset" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [u13, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "Charset" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g23) (rt24) = .ok none (rt24)) →
    (isFunction (g23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [u13]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw4) "append" (rt26) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [u12, call25]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ((rt31).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt31) = .ok none rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (callkw4) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_header_py_make_header_wp : w17d_Lib_email_header_py_make_header_spec := by
  unfold w17d_Lib_email_header_py_make_header_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_header_py_Header___init___code : Code :=
{
  name := "__init__"
  qualname := "Header.__init__"
  flags := 201326595
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create a MIME-compliant header that can contain many character sets.\n\nOptional s is the initial header value.  If None, the initial header\nvalue is not set.  You can later append to the header with .append()\nmethod calls.  s may be a byte string or a string, but see the\n.append() documentation for semantics.\n\nOptional charset serves two purposes: it has the same meaning as the\ncharset argument to the .append() method.  It also sets the default\ncharacter set for all subsequent .append() calls that omit the charset\nargument.  If charset is not provided in the constructor, the us-ascii\ncharset is used both as s's initial charset and as the default for\nsubsequent .append() calls.\n\nThe maximum line length can be specified explicitly via maxlinelen. For\nsplitting the first line to a shorter value (to account for the field\nheader which isn't included in s, e.g. 'Subject') pass in the name of\nthe field in header_name.  The default maxlinelen is 78 as recommended\nby RFC 2822.\n\ncontinuation_ws must be RFC 2822 compliant folding whitespace (usually\neither a space or a hard tab) which will be prepended to continuation\nlines.\n\nerrors is passed through to the .append() call.\n"]
  names := #["USASCII", "isinstance", "Charset", "_charset", "_continuation_ws", "_chunks", "append", "MAXLINELEN", "_maxlinelen", "_headerlen", "len"]
  localsplusnames := #["self", "s", "charset", "maxlinelen", "header_name", "continuation_ws", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 33 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_header_py_Header___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt7 rt8 rt9 : Rt) (arg2 g1 arg0 arg5 arg1 arg3 g6 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 = .none) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "MAXLINELEN" r = .ok g6 { r with rt := rt7 }) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (g6) (rt7) = .ok () rt8) →
    (arg4 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (Val.int 0) (rt8) = .ok () rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt7 rt8 rt10 rt12 rt14 rt15 : Rt) (arg2 g1 arg0 arg5 arg1 arg3 g6 arg4 g9 call11 res13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 = .none) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "MAXLINELEN" r = .ok g6 { r with rt := rt7 }) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (g6) (rt7) = .ok () rt8) →
    (arg4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "len" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg4]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call11) (Val.int 2) (rt12) = .ok res13 rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (res13) (rt14) = .ok () rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt7 : Rt) (arg2 g1 arg0 arg5 arg1 arg3 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 = .none) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt5) = .ok () rt6) →
    (arg4 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (Val.int 0) (rt6) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt8 rt10 rt12 rt13 : Rt) (arg2 g1 arg0 arg5 arg1 arg3 arg4 g7 call9 res11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 = .none) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt5) = .ok () rt6) →
    (arg4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "len" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg4]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call9) (Val.int 2) (rt10) = .ok res11 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (res11) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt10 rt12 rt13 rt14 : Rt) (arg2 g1 arg0 arg5 arg1 m7 self8 arg6 call9 arg3 g11 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, g1, arg6]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "MAXLINELEN" r = .ok g11 { r with rt := rt12 }) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (g11) (rt12) = .ok () rt13) →
    (arg4 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (Val.int 0) (rt13) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt10 rt12 rt13 rt15 rt17 rt19 rt20 : Rt) (arg2 g1 arg0 arg5 arg1 m7 self8 arg6 call9 arg3 g11 arg4 g14 call16 res18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, g1, arg6]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "MAXLINELEN" r = .ok g11 { r with rt := rt12 }) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (g11) (rt12) = .ok () rt13) →
    (arg4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "len" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg4]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call16) (Val.int 2) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (res18) (rt19) = .ok () rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt10 rt11 rt12 : Rt) (arg2 g1 arg0 arg5 arg1 m7 self8 arg6 call9 arg3 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, g1, arg6]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt10) = .ok () rt11) →
    (arg4 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (Val.int 0) (rt11) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt10 rt11 rt13 rt15 rt17 rt18 : Rt) (arg2 g1 arg0 arg5 arg1 m7 self8 arg6 call9 arg3 arg4 g12 call14 res16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "USASCII" r = .ok g1 { r with rt := rt2 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (g1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt4).heap.size) ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, g1, arg6]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt10) = .ok () rt11) →
    (arg4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "len" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg4]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call14) (Val.int 2) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (res16) (rt17) = .ok () rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt10 rt11 rt12 rt13 : Rt) (arg2 g1 g3 call5 arg0 arg5 arg1 arg3 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Charset" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (arg2) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt10).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok () rt11) →
    (arg1 = .none) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt11) = .ok () rt12) →
    (arg4 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (Val.int 0) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt10 rt11 rt12 rt14 rt16 rt18 rt19 : Rt) (arg2 g1 g3 call5 arg0 arg5 arg1 arg3 arg4 g13 call15 res17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Charset" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (arg2) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt10).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok () rt11) →
    (arg1 = .none) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt11) = .ok () rt12) →
    (arg4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "len" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg4]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call15) (Val.int 2) (rt16) = .ok res17 rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (res17) (rt18) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt10 rt11 rt12 rt16 rt17 rt18 : Rt) (arg2 g1 g3 call5 arg0 arg5 arg1 m13 self14 arg6 call15 arg3 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Charset" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (arg2) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt10).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok () rt11) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg1, arg2, arg6]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt16) = .ok () rt17) →
    (arg4 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (Val.int 0) (rt17) = .ok () rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt10 rt11 rt12 rt16 rt17 rt19 rt21 rt23 rt24 : Rt) (arg2 g1 g3 call5 arg0 arg5 arg1 m13 self14 arg6 call15 arg3 arg4 g18 call20 res22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Charset" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (arg2) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt10).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok () rt11) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg1, arg2, arg6]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt16) = .ok () rt17) →
    (arg4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "len" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g18) (rt19) = .ok none (rt19)) →
    (isFunction (g18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [arg4]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call20) (Val.int 2) (rt21) = .ok res22 rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (res22) (rt23) = .ok () rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 rt16 rt20 rt21 rt22 : Rt) (arg2 g1 g3 call5 g9 call11 arg0 arg5 arg1 m17 self18 arg6 call19 arg3 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Charset" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (call11) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt14).heap.size) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok () rt15) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [arg1, call11, arg6]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt20) = .ok () rt21) →
    (arg4 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (Val.int 0) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 rt16 rt20 rt21 rt23 rt25 rt27 rt28 : Rt) (arg2 g1 g3 call5 g9 call11 arg0 arg5 arg1 m17 self18 arg6 call19 arg3 arg4 g22 call24 res26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___init___code) →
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
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Charset" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (call11) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_continuation_ws" (arg5) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_chunks" (.ref (rt14).heap.size) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok () rt15) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [arg1, call11, arg6]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxlinelen" (arg3) (rt20) = .ok () rt21) →
    (arg4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "len" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [arg4]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call24) (Val.int 2) (rt25) = .ok res26 rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_headerlen" (res26) (rt27) = .ok () rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_header_py_Header___init___wp : w17d_Lib_email_header_py_Header___init___spec := by
  unfold w17d_Lib_email_header_py_Header___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_header_py_Header___str___code (k_4 : Val) : Code :=
{
  name := "__str__"
  qualname := "Header.__str__"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return the string value of the header.", .str "ascii", .str "surrogateescape", .str "replace", k_4]
  names := #["_normalize", "_chunks", "_charset", "UNKNOWN8BIT", "encode", "decode", "_nonctext", "append", "SPACE", "EMPTYSTRING", "join"]
  localsplusnames := #["self", "uchunks", "lastcs", "lastspace", "string", "charset", "nextcs", "original_bytes", "hasspace"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 241 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST, arg := 5 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 117 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 4 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 6 }, { op := .JUMP_FORWARD, arg := 36 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 4 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 6 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 243 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_header_py_Header___str___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___str___code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_normalize" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt13 rt14 rt18 : Rt) (k_4 arg0 m2 self3 call4 a7 it8 idx9 g12 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header___str___code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_normalize" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_chunks" ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }) = .ok a7 rt6) →
    (∀ e c, (getIterStack e c (a7) : RM (List Val)) (rt6) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "EMPTYSTRING" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getMethod ctx (g12) "join" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.ref (rt5).heap.size]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_header_py_Header___str___wp : w17d_Lib_email_header_py_Header___str___spec := by
  unfold w17d_Lib_email_header_py_Header___str___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_header_py_Header__nonctext_code (k_1 : Val) : Code :=
{
  name := "_nonctext"
  qualname := "Header._nonctext"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "True if string s is not a ctext character of RFC822.\n        ", k_1]
  names := #["isspace"]
  localsplusnames := #["self", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_header_py_Header__nonctext_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header__nonctext_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "isspace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (k_1 arg1 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header__nonctext_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "isspace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 : Rt) (k_1 arg1 m2 self3 call4 : Val) (in8 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_header_py_Header__nonctext_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "isspace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (∀ ctx, om.contains ctx (k_1) (arg1) (rt7) = .ok in8 rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.bool (((if in8 then 1 else 0) ^^^ 0) != 0)) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_header_py_Header__nonctext_wp : w17d_Lib_email_header_py_Header__nonctext_spec := by
  unfold w17d_Lib_email_header_py_Header__nonctext_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_headerregistry_py_BaseHeader_fold_code (k_6 : Val) : Code :=
{
  name := "fold"
  qualname := "BaseHeader.fold"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Fold header according to policy.\n\nThe parsed representation of the header is folded according to\nRFC5322 rules, as modified by the policy.  If the parse tree\ncontains surrogateescaped bytes, the bytes are CTE encoded using\nthe charset 'unknown-8bit\".\n\nAny non-ASCII characters in the parse tree are CTE encoded using\ncharset utf-8. XXX: make this a policy setting.\n\nThe returned value is an ASCII-only string possibly containing linesep\ncharacters, and ending with a linesep character.  The string includes\nthe header name and the ': ' separator.\n\n", .str "header-name", .str ":", .str "header-sep", .str " ", .str "fws", k_6]
  names := #["parser", "Header", "HeaderLabel", "ValueTerminal", "name", "_parse_tree", "append", "CFWSList", "WhiteSpaceTerminal", "fold"]
  localsplusnames := #["self", "policy", "header"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_headerregistry_py_BaseHeader_fold_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_BaseHeader_fold_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "parser" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt16 rt18 rt19 rt22 rt24 rt26 rt27 rt30 rt31 rt35 rt36 rt39 rt40 rt43 rt45 rt47 rt48 rt51 rt54 rt55 rt60 : Rt) (k_6 g1 a4 g5 a8 g9 a12 arg0 a14 call15 g17 a20 call21 call23 call25 a28 m32 self33 g34 a37 g38 a41 call42 call44 call46 m49 self50 a52 call53 m56 self57 arg1 callkw59 : Val) (kw58 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_BaseHeader_fold_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "parser" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "Header" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "parser" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "HeaderLabel" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "parser" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ValueTerminal" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt11) = .ok a14 rt13) →
    (methodParts (a12) (rt13) = .ok none (rt13)) →
    (isFunction (a12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [a14, .str "header-name"]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "parser" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "ValueTerminal" (rt18) = .ok a20 rt19) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [.str ":", .str "header-sep"]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (methodParts (a8) ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) }) = .ok none ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) })) →
    (isFunction (a8) ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) }) = .ok false ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a8) (withSelf (.null) [.ref (rt22).heap.size]) [] ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) }) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (a4) ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) }) = .ok none ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) })) →
    (isFunction (a4) ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) }) = .ok false ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.ref (rt24).heap.size]) [] ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) }) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_parse_tree" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok true rt30) →
    (∀ ctx, om.getMethod ctx (call25) "append" (rt30) = .ok (m32, self33) rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "parser" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getAttr ctx (g34) "CFWSList" (rt35) = .ok a37 rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "parser" r = .ok g38 { r with rt := rt39 }) →
    (∀ ctx, om.getAttr ctx (g38) "WhiteSpaceTerminal" (rt39) = .ok a41 rt40) →
    (methodParts (a41) (rt40) = .ok none (rt40)) →
    (isFunction (a41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (a41) (withSelf (.null) [.str " ", .str "fws"]) [] (rt40) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (methodParts (a37) ({ rt43 with heap := (rt43).heap.push (.list ([call42] : List Val).toArray) }) = .ok none ({ rt43 with heap := (rt43).heap.push (.list ([call42] : List Val).toArray) })) →
    (isFunction (a37) ({ rt43 with heap := (rt43).heap.push (.list ([call42] : List Val).toArray) }) = .ok false ({ rt43 with heap := (rt43).heap.push (.list ([call42] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a37) (withSelf (.null) [.ref (rt43).heap.size]) [] ({ rt43 with heap := (rt43).heap.push (.list ([call42] : List Val).toArray) }) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (methodParts (m32) (rt45) = .ok none (rt45)) →
    (isFunction (m32) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call44]) [] (rt45) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call25) "append" (rt47) = .ok (m49, self50) rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "_parse_tree" (rt48) = .ok a52 rt51) →
    (methodParts (m49) (rt51) = .ok none (rt51)) →
    (isFunction (m49) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m49) (withSelf (self50) [a52]) [] (rt51) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call25) "fold" (rt54) = .ok (m56, self57) rt55) →
    (kwNames (k_6) (rt55) = .ok kw58 (rt55)) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) [arg1]) kw58 (rt55) = .ok callkw59 rt60) →
    (rt60.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 58) f none rt = .ok (callkw59) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt16 rt18 rt19 rt22 rt24 rt26 rt27 rt30 rt31 rt34 rt37 rt38 rt43 : Rt) (k_6 g1 a4 g5 a8 g9 a12 arg0 a14 call15 g17 a20 call21 call23 call25 a28 m32 self33 a35 call36 m39 self40 arg1 callkw42 : Val) (kw41 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_BaseHeader_fold_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "parser" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "Header" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "parser" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "HeaderLabel" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "parser" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ValueTerminal" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt11) = .ok a14 rt13) →
    (methodParts (a12) (rt13) = .ok none (rt13)) →
    (isFunction (a12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) [a14, .str "header-name"]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "parser" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "ValueTerminal" (rt18) = .ok a20 rt19) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [.str ":", .str "header-sep"]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (methodParts (a8) ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) }) = .ok none ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) })) →
    (isFunction (a8) ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) }) = .ok false ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a8) (withSelf (.null) [.ref (rt22).heap.size]) [] ({ rt22 with heap := (rt22).heap.push (.list ([call15, call21] : List Val).toArray) }) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (a4) ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) }) = .ok none ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) })) →
    (isFunction (a4) ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) }) = .ok false ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.ref (rt24).heap.size]) [] ({ rt24 with heap := (rt24).heap.push (.list ([call23] : List Val).toArray) }) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_parse_tree" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok false rt30) →
    (∀ ctx, om.getMethod ctx (call25) "append" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_parse_tree" (rt31) = .ok a35 rt34) →
    (methodParts (m32) (rt34) = .ok none (rt34)) →
    (isFunction (m32) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [a35]) [] (rt34) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call25) "fold" (rt37) = .ok (m39, self40) rt38) →
    (kwNames (k_6) (rt38) = .ok kw41 (rt38)) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg1]) kw41 (rt38) = .ok callkw42 rt43) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (callkw42) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_headerregistry_py_BaseHeader_fold_wp : w17d_Lib_email_headerregistry_py_BaseHeader_fold_spec := by
  unfold w17d_Lib_email_headerregistry_py_BaseHeader_fold_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_headerregistry_py_HeaderRegistry___init___code : Code :=
{
  name := "__init__"
  qualname := "HeaderRegistry.__init__"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Create a header_factory that works with the Policy API.\n\nbase_class is the class that will be the last class in the created\nheader class's __bases__ list.  default_class is the class that will be\nused if \"name\" (see __call__) does not appear in the registry.\nuse_default_map controls whether or not the default mapping of names to\nspecialized classes is copied in to the registry when the factory is\ncreated.  The default is True.\n\n"]
  names := #["registry", "base_class", "default_class", "update", "_default_header_map"]
  localsplusnames := #["self", "base_class", "default_class", "use_default_map"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_headerregistry_py_HeaderRegistry___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (mp1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_HeaderRegistry___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "registry" (mp1) (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt8 rt9 rt11 rt15 rt17 : Rt) (mp1 arg0 arg1 arg2 arg3 a10 m12 self13 g14 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_HeaderRegistry___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "registry" (mp1) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "base_class" (arg1) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "default_class" (arg2) (rt5) = .ok () rt6) →
    (∀ ctx, om.isTrue ctx (arg3) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "registry" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "update" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "_default_header_map" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (m12) (rt15) = .ok none (rt15)) →
    (isFunction (m12) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [g14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt5 rt6 rt8 : Rt) (mp1 arg0 arg1 arg2 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_HeaderRegistry___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "registry" (mp1) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "base_class" (arg1) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "default_class" (arg2) (rt5) = .ok () rt6) →
    (∀ ctx, om.isTrue ctx (arg3) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_headerregistry_py_HeaderRegistry___init___wp : w17d_Lib_email_headerregistry_py_HeaderRegistry___init___spec := by
  unfold w17d_Lib_email_headerregistry_py_HeaderRegistry___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___code : Code :=
{
  name := "__getitem__"
  qualname := "HeaderRegistry.__getitem__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "_"]
  names := #["registry", "get", "lower", "default_class", "type", "__name__", "base_class"]
  localsplusnames := #["self", "name", "cls"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "registry" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt10 rt11 rt14 rt16 rt17 rt20 rt21 rt24 rt25 rt27 : Rt) (arg0 a2 m4 self5 arg1 m7 self8 call9 a12 call13 g15 a18 res19 a22 mp23 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "registry" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" (rt3) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "default_class" (rt10) = .ok a12 rt11) →
    (methodParts (m4) (rt11) = .ok none (rt11)) →
    (isFunction (m4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call9, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (call13) "__name__" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 0 (.str "_") (a18) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "base_class" (rt20) = .ok a22 rt21) →
    (mkDict ({ rt21 with heap := (rt21).heap.push (.tuple ([call13, a22] : List Val).toArray) }) = .ok mp23 rt24) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp23) : RM Unit) (rt24) = .ok () rt25) →
    (methodParts (g15) (rt25) = .ok none (rt25)) →
    (isFunction (g15) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [res19, .ref (rt21).heap.size, mp23]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call26) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___wp : w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___spec := by
  unfold w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message___init___code : Code :=
{
  name := "__init__"
  qualname := "Message.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none, .str "text/plain"]
  names := #["policy", "_headers", "_unixfrom", "_payload", "_charset", "preamble", "epilogue", "defects", "_default_type"]
  localsplusnames := #["self", "policy"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .COPY, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "policy" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_headers" (.ref (rt1).heap.size) ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_unixfrom" (.none) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (.none) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (.none) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "preamble" (.none) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "epilogue" (.none) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "defects" (.ref (rt7).heap.size) ({ rt7 with heap := (rt7).heap.push (.list ([] : List Val).toArray) }) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_default_type" (.str "text/plain") (rt8) = .ok () rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_message_py_Message___init___wp : w17d_Lib_email_message_py_Message___init___spec := by
  unfold w17d_Lib_email_message_py_Message___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message_set_payload_code : Code :=
{
  name := "set_payload"
  qualname := "Message.set_payload"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set the payload to the given value.\n\nOptional charset sets the message's default character set.  See\nset_charset() for details.\n", .str "encode", .str "surrogateescape", .str "decode", .str "ascii"]
  names := #["hasattr", "_payload", "isinstance", "Charset", "encode", "output_charset", "decode", "set_charset"]
  localsplusnames := #["self", "payload", "charset"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 74 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message_set_payload_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 : Rt) (g1 arg1 call3 arg2 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (arg2 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (arg1) (rt6) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 : Rt) (g1 arg1 call3 g7 call9 m14 self15 call16 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, .str "decode"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getMethod ctx (arg1) "decode" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [.str "ascii", .str "surrogateescape"]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call16) (rt17) = .ok () rt18) →
    (arg2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 rt19 rt23 : Rt) (g1 arg1 call3 g7 call9 m14 self15 call16 arg0 arg2 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, .str "decode"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getMethod ctx (arg1) "decode" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [.str "ascii", .str "surrogateescape"]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call16) (rt17) = .ok () rt18) →
    (arg2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "set_charset" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg2]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 : Rt) (g1 arg1 call3 g7 call9 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, .str "decode"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (arg1) (rt12) = .ok () rt13) →
    (arg2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt18 : Rt) (g1 arg1 call3 g7 call9 arg0 arg2 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, .str "decode"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (arg1) (rt12) = .ok () rt13) →
    (arg2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "set_charset" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg2]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt21 rt23 rt25 rt27 rt28 rt32 rt33 rt34 rt38 : Rt) (g1 arg1 call3 arg2 g7 g9 call11 m16 self17 a19 call20 g22 call24 m29 self30 call31 arg0 m35 self36 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.getAttr ctx (arg2) "output_charset" (rt15) = .ok a19 rt18) →
    (methodParts (m16) (rt18) = .ok none (rt18)) →
    (isFunction (m16) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [a19, .str "surrogateescape"]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "hasattr" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [call20, .str "decode"]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok true rt27) →
    (∀ ctx, om.getMethod ctx (call20) "decode" (rt27) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [.str "ascii", .str "surrogateescape"]) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call31) (rt32) = .ok () rt33) →
    (∀ ctx, om.getMethod ctx (arg0) "set_charset" (rt33) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [arg2]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt21 rt23 rt25 rt27 rt28 rt29 rt33 : Rt) (g1 arg1 call3 arg2 g7 g9 call11 m16 self17 a19 call20 g22 call24 arg0 m30 self31 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.getAttr ctx (arg2) "output_charset" (rt15) = .ok a19 rt18) →
    (methodParts (m16) (rt18) = .ok none (rt18)) →
    (isFunction (m16) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [a19, .str "surrogateescape"]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "hasattr" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [call20, .str "decode"]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok false rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call20) (rt27) = .ok () rt28) →
    (∀ ctx, om.getMethod ctx (arg0) "set_charset" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [arg2]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt25 rt27 rt29 rt31 rt32 rt36 rt37 : Rt) (g1 arg1 call3 arg2 g7 g9 call11 g15 call17 m20 self21 a23 call24 g26 call28 m33 self34 call35 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Charset" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg2]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (call17) "output_charset" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23, .str "surrogateescape"]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [call24, .str "decode"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok true rt31) →
    (∀ ctx, om.getMethod ctx (call24) "decode" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [.str "ascii", .str "surrogateescape"]) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call35) (rt36) = .ok () rt37) →
    (call17 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt25 rt27 rt29 rt31 rt32 rt36 rt37 rt38 rt42 : Rt) (g1 arg1 call3 arg2 g7 g9 call11 g15 call17 m20 self21 a23 call24 g26 call28 m33 self34 call35 arg0 m39 self40 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Charset" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg2]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (call17) "output_charset" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23, .str "surrogateescape"]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [call24, .str "decode"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok true rt31) →
    (∀ ctx, om.getMethod ctx (call24) "decode" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [.str "ascii", .str "surrogateescape"]) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call35) (rt36) = .ok () rt37) →
    (call17 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "set_charset" (rt37) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [call17]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt25 rt27 rt29 rt31 rt32 : Rt) (g1 arg1 call3 arg2 g7 g9 call11 g15 call17 m20 self21 a23 call24 g26 call28 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Charset" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg2]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (call17) "output_charset" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23, .str "surrogateescape"]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [call24, .str "decode"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok false rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call24) (rt31) = .ok () rt32) →
    (call17 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt25 rt27 rt29 rt31 rt32 rt33 rt37 : Rt) (g1 arg1 call3 arg2 g7 g9 call11 g15 call17 m20 self21 a23 call24 g26 call28 arg0 m34 self35 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_payload_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .str "encode"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Charset" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "Charset" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg2]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "encode" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (call17) "output_charset" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23, .str "surrogateescape"]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [call24, .str "decode"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok false rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_payload" (call24) (rt31) = .ok () rt32) →
    (call17 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "set_charset" (rt32) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [call17]) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_message_py_Message_set_payload_wp : w17d_Lib_email_message_py_Message_set_payload_spec := by
  unfold w17d_Lib_email_message_py_Message_set_payload_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message_set_charset_code (k_6 : Val) : Code :=
{
  name := "set_charset"
  qualname := "Message.set_charset"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Set the charset of the payload to a given character set.\n\ncharset can be a Charset instance, a string naming a character set, or\nNone.  If it is a string it will be converted to a Charset instance.\nIf charset is None, the charset parameter will be removed from the\nContent-Type field.  Anything else will generate a TypeError.\n\nThe message will be assumed to be of type text/* encoded with\ncharset.input_charset.  It will be converted to charset.output_charset\nand encoded properly, if needed, when generating the plain text\nrepresentation of the message.  MIME headers (MIME-Version,\nContent-Type, Content-Transfer-Encoding) will be added as needed.\n", .str "charset", .str "MIME-Version", .str "1.0", .str "Content-Type", .str "text/plain", k_6, .str "Content-Transfer-Encoding", .str "ascii", .str "surrogateescape"]
  names := #["del_param", "_charset", "isinstance", "Charset", "add_header", "get_output_charset", "set_param", "body_encode", "_payload", "get_body_encoding", "TypeError", "encode", "UnicodeError", "output_charset"]
  localsplusnames := #["self", "charset", "cte", "payload"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 32 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 129 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .LOAD_CONST, arg := 9 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 44 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_FORWARD, arg := 4 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[195, 54, 8, 68, 2, 0, 196, 2, 31, 70, 13, 3, 196, 34, 18, 68, 53, 2, 196, 52, 1, 70, 13, 3, 196, 53, 38, 69, 30, 5, 197, 27, 2, 70, 13, 3, 197, 29, 1, 69, 30, 5, 197, 30, 43, 70, 13, 3, 198, 12, 1, 70, 13, 3]
}

def w17d_Lib_email_message_py_Message_set_charset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_charset_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "del_param" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (k_6 arg1 arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_charset_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "del_param" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "charset"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_charset" (.none) (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_set_charset_code k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 32 } (ev1) (rt2)))

theorem w17d_Lib_email_message_py_Message_set_charset_wp : w17d_Lib_email_message_py_Message_set_charset_spec := by
  unfold w17d_Lib_email_message_py_Message_set_charset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message___setitem___code : Code :=
{
  name := "__setitem__"
  qualname := "Message.__setitem__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Set the value of a header.\n\nNote: this does not overwrite an existing header with the same field\nname.  Use __delitem__() first to delete any existing headers.\n", .str "There may be at most {} {} headers in a message"]
  names := #["policy", "header_max_count", "lower", "_headers", "ValueError", "format", "append", "header_store_parse"]
  localsplusnames := #["self", "name", "val", "max_count", "lname", "found", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 105 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 69 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 103 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 83 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message___setitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___setitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "policy" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt10 rt14 rt15 rt19 rt20 rt21 rt23 rt26 rt28 rt32 rt34 : Rt) (arg0 a2 m4 self5 arg1 call6 m11 self12 call13 a16 it17 idx18 a22 m24 self25 a27 m29 self30 arg2 call31 call33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___setitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "policy" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "header_max_count" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt14) = .ok a16 rt15) →
    (∀ e c, (getIterStack e c (a16) : RM (List Val)) (rt15) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "append" (rt21) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "policy" (rt23) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "header_store_parse" (rt26) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [arg1, arg2]) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (m24) (rt32) = .ok none (rt32)) →
    (isFunction (m24) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt10 rt12 rt15 rt17 rt21 rt23 : Rt) (arg0 a2 m4 self5 arg1 call6 a11 m13 self14 a16 m18 self19 arg2 call20 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___setitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "policy" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "header_max_count" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "append" (rt10) = .ok (m13, self14) rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "policy" (rt12) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "header_store_parse" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [arg1, arg2]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (m13) (rt21) = .ok none (rt21)) →
    (isFunction (m13) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_message_py_Message___setitem___wp : w17d_Lib_email_message_py_Message___setitem___spec := by
  unfold w17d_Lib_email_message_py_Message___setitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message___delitem___code : Code :=
{
  name := "__delitem__"
  qualname := "Message.__delitem__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Delete all occurrences of a header, if present.\n\nDoes not raise an exception if the header is missing.\n"]
  names := #["lower", "_headers", "append"]
  localsplusnames := #["self", "name", "newheaders", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message___delitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___delitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt12 : Rt) (arg1 m2 self3 call4 arg0 a7 it8 idx9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___delitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" ({ rt5 with heap := (rt5).heap.push (.list ([] : List Val).toArray) }) = .ok a7 rt6) →
    (∀ e c, (getIterStack e c (a7) : RM (List Val)) (rt6) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_headers" (.ref (rt5).heap.size) (rt11) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_message_py_Message___delitem___wp : w17d_Lib_email_message_py_Message___delitem___spec := by
  unfold w17d_Lib_email_message_py_Message___delitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message___contains___code : Code :=
{
  name := "__contains__"
  qualname := "Message.__contains__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.bool true]
  names := #["lower", "_headers"]
  localsplusnames := #["self", "name", "name_lower", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message___contains___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___contains___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 : Rt) (arg1 m2 self3 call4 arg0 a7 it8 idx9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message___contains___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt5) = .ok a7 rt6) →
    (∀ e c, (getIterStack e c (a7) : RM (List Val)) (rt6) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.bool false) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_message_py_Message___contains___wp : w17d_Lib_email_message_py_Message___contains___spec := by
  unfold w17d_Lib_email_message_py_Message___contains___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message_get_code : Code :=
{
  name := "get"
  qualname := "Message.get"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get a header value.\n\nLike __getitem__() but return failobj instead of None when the field\nis missing.\n"]
  names := #["lower", "_headers", "policy", "header_fetch_parse"]
  localsplusnames := #["self", "name", "failobj", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message_get_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 : Rt) (arg1 m2 self3 call4 arg0 a7 it8 idx9 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_get_code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt5) = .ok a7 rt6) →
    (∀ e c, (getIterStack e c (a7) : RM (List Val)) (rt6) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (arg2) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_message_py_Message_get_wp : w17d_Lib_email_message_py_Message_get_spec := by
  unfold w17d_Lib_email_message_py_Message_get_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message_get_all_code : Code :=
{
  name := "get_all"
  qualname := "Message.get_all"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return a list of all the values for the named field.\n\nThese will be sorted in the order they appeared in the original\nmessage, and may contain duplicates.  Any fields deleted and\nre-inserted are always appended to the header list.\n\nIf no such fields exist, failobj is returned (defaults to None).\n"]
  names := #["lower", "_headers", "append", "policy", "header_fetch_parse"]
  localsplusnames := #["self", "name", "failobj", "values", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 70 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message_get_all_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_get_all_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt13 : Rt) (arg1 m2 self3 call4 arg0 a7 it8 idx9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_get_all_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt5) = .ok a7 rt6) →
    (∀ e c, (getIterStack e c (a7) : RM (List Val)) (rt6) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ ctx, om.isTrue ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok true rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt13 : Rt) (arg1 m2 self3 call4 arg0 a7 it8 idx9 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_get_all_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt5) = .ok a7 rt6) →
    (∀ e c, (getIterStack e c (a7) : RM (List Val)) (rt6) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ ctx, om.isTrue ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt11) = .ok false rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (arg2) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17d_Lib_email_message_py_Message_get_all_wp : w17d_Lib_email_message_py_Message_get_all_spec := by
  unfold w17d_Lib_email_message_py_Message_get_all_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17d_Lib_email_message_py_Message_replace_header_code : Code :=
{
  name := "replace_header"
  qualname := "Message.replace_header"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Replace a header.\n\nReplace the first matching header found in the message, retaining\nheader order and case.  If no matching header was found, a KeyError is\nraised.\n"]
  names := #["lower", "zip", "range", "len", "_headers", "policy", "header_store_parse", "KeyError"]
  localsplusnames := #["self", "_name", "_value", "i", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 73 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 66 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }]
  exceptiontable := #[]
}

def w17d_Lib_email_message_py_Message_replace_header_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_replace_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt12 rt15 rt17 rt18 rt21 rt24 rt25 rt27 rt29 rt31 : Rt) (arg1 m2 self3 call4 g6 g8 g10 arg0 a13 call14 call16 a19 call20 it22 idx23 g26 call28 ev30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17d_Lib_email_message_py_Message_replace_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "zip" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "range" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "len" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt11) = .ok a13 rt12) →
    (methodParts (g10) (rt12) = .ok none (rt12)) →
    (isFunction (g10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [a13]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g8) (rt15) = .ok none (rt15)) →
    (isFunction (g8) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_headers" (rt17) = .ok a19 rt18) →
    (methodParts (g6) (rt18) = .ok none (rt18)) →
    (isFunction (g6) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call16, a19]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call20) : RM (List Val)) (rt21) = .ok [it22, idx23] rt24) →
    (∀ e, (virtualNext e (it22) (idx23) : RM (Option (Val × Val))) (rt24) = .ok none rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "KeyError" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [call4]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call28) (Val.null) (rt29) = .error (.exc ev30) rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev30)) (excFinalRt P { f with instrPtr := 156 } (ev30) (rt31)))

theorem w17d_Lib_email_message_py_Message_replace_header_wp : w17d_Lib_email_message_py_Message_replace_header_spec := by
  unfold w17d_Lib_email_message_py_Message_replace_header_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17d-Lib-email--parseaddr-py-AddrlistClass-getatom"
    pyFile := "Lib/email/_parseaddr.py"
    pyFns := ["AddrlistClass.getatom"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=db52c8e93fc2c7d8)."
    source := "Lib/email/_parseaddr.py:AddrlistClass.getatom"
    status := .proven
    prop := ``w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_spec
    thm := some ``w17d_Lib_email__parseaddr_py_AddrlistClass_getatom_wp },
  { id := "bytecode-wp-w17d-Lib-email--parseaddr-py-AddressList---add--"
    pyFile := "Lib/email/_parseaddr.py"
    pyFns := ["AddressList.__add__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=c6c8758d6a28e1d1)."
    source := "Lib/email/_parseaddr.py:AddressList.__add__"
    status := .proven
    prop := ``w17d_Lib_email__parseaddr_py_AddressList___add___spec
    thm := some ``w17d_Lib_email__parseaddr_py_AddressList___add___wp },
  { id := "bytecode-wp-w17d-Lib-email--parseaddr-py-AddressList---iadd--"
    pyFile := "Lib/email/_parseaddr.py"
    pyFns := ["AddressList.__iadd__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=ea9c780b4db14173)."
    source := "Lib/email/_parseaddr.py:AddressList.__iadd__"
    status := .proven
    prop := ``w17d_Lib_email__parseaddr_py_AddressList___iadd___spec
    thm := some ``w17d_Lib_email__parseaddr_py_AddressList___iadd___wp },
  { id := "bytecode-wp-w17d-Lib-email--parseaddr-py-AddressList---sub--"
    pyFile := "Lib/email/_parseaddr.py"
    pyFns := ["AddressList.__sub__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=2a3712cbb6e3afbb)."
    source := "Lib/email/_parseaddr.py:AddressList.__sub__"
    status := .proven
    prop := ``w17d_Lib_email__parseaddr_py_AddressList___sub___spec
    thm := some ``w17d_Lib_email__parseaddr_py_AddressList___sub___wp },
  { id := "bytecode-wp-w17d-Lib-email--parseaddr-py-AddressList---isub--"
    pyFile := "Lib/email/_parseaddr.py"
    pyFns := ["AddressList.__isub__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=067239de5bc114ca)."
    source := "Lib/email/_parseaddr.py:AddressList.__isub__"
    status := .proven
    prop := ``w17d_Lib_email__parseaddr_py_AddressList___isub___spec
    thm := some ``w17d_Lib_email__parseaddr_py_AddressList___isub___wp },
  { id := "bytecode-wp-w17d-Lib-email--policybase-py--PolicyBase---init--"
    pyFile := "Lib/email/_policybase.py"
    pyFns := ["_PolicyBase.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=afad6299c1381718)."
    source := "Lib/email/_policybase.py:_PolicyBase.__init__"
    status := .proven
    prop := ``w17d_Lib_email__policybase_py__PolicyBase___init___spec
    thm := some ``w17d_Lib_email__policybase_py__PolicyBase___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-base64mime-py-body-encode"
    pyFile := "Lib/email/base64mime.py"
    pyFns := ["body_encode"]
    statement := "Certified bytecode WP with E37 blind external spec (6/9 non-trivial mutants killed, 3 paths, sha256=99f74318ddd63a1f)."
    source := "Lib/email/base64mime.py:body_encode"
    status := .proven
    prop := ``w17d_Lib_email_base64mime_py_body_encode_spec
    thm := some ``w17d_Lib_email_base64mime_py_body_encode_wp },
  { id := "bytecode-wp-w17d-Lib-email-charset-py-Charset-body-encode"
    pyFile := "Lib/email/charset.py"
    pyFns := ["Charset.body_encode"]
    statement := "Certified bytecode WP with E37 blind external spec (9/10 non-trivial mutants killed, 8 paths, sha256=237639358acd0641)."
    source := "Lib/email/charset.py:Charset.body_encode"
    status := .proven
    prop := ``w17d_Lib_email_charset_py_Charset_body_encode_spec
    thm := some ``w17d_Lib_email_charset_py_Charset_body_encode_wp },
  { id := "bytecode-wp-w17d-Lib-email-encoders-py-encode-7or8bit"
    pyFile := "Lib/email/encoders.py"
    pyFns := ["encode_7or8bit"]
    statement := "Certified bytecode WP with E37 blind external spec (10/10 non-trivial mutants killed, 3 paths, sha256=2528088d85b9d7d2)."
    source := "Lib/email/encoders.py:encode_7or8bit"
    status := .proven
    prop := ``w17d_Lib_email_encoders_py_encode_7or8bit_spec
    thm := some ``w17d_Lib_email_encoders_py_encode_7or8bit_wp },
  { id := "bytecode-wp-w17d-Lib-email-errors-py-MessageDefect---init--"
    pyFile := "Lib/email/errors.py"
    pyFns := ["MessageDefect.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=4c4d9c115d1dfa04)."
    source := "Lib/email/errors.py:MessageDefect.__init__"
    status := .proven
    prop := ``w17d_Lib_email_errors_py_MessageDefect___init___spec
    thm := some ``w17d_Lib_email_errors_py_MessageDefect___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-feedparser-py-FeedParser---init--"
    pyFile := "Lib/email/feedparser.py"
    pyFns := ["FeedParser.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/7 non-trivial mutants killed, 4 paths, sha256=e302bd36594edff5)."
    source := "Lib/email/feedparser.py:FeedParser.__init__"
    status := .proven
    prop := ``w17d_Lib_email_feedparser_py_FeedParser___init___spec
    thm := some ``w17d_Lib_email_feedparser_py_FeedParser___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-feedparser-py-BytesFeedParser-feed"
    pyFile := "Lib/email/feedparser.py"
    pyFns := ["BytesFeedParser.feed"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=38d778db6bbba696)."
    source := "Lib/email/feedparser.py:BytesFeedParser.feed"
    status := .proven
    prop := ``w17d_Lib_email_feedparser_py_BytesFeedParser_feed_spec
    thm := some ``w17d_Lib_email_feedparser_py_BytesFeedParser_feed_wp },
  { id := "bytecode-wp-w17d-Lib-email-generator-py-Generator---init--"
    pyFile := "Lib/email/generator.py"
    pyFns := ["Generator.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 6 paths, sha256=09be2834e8b56309)."
    source := "Lib/email/generator.py:Generator.__init__"
    status := .proven
    prop := ``w17d_Lib_email_generator_py_Generator___init___spec
    thm := some ``w17d_Lib_email_generator_py_Generator___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-generator-py-DecodedGenerator---init--"
    pyFile := "Lib/email/generator.py"
    pyFns := ["DecodedGenerator.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=6e423e7dcd9cfec3)."
    source := "Lib/email/generator.py:DecodedGenerator.__init__"
    status := .proven
    prop := ``w17d_Lib_email_generator_py_DecodedGenerator___init___spec
    thm := some ``w17d_Lib_email_generator_py_DecodedGenerator___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-header-py-make-header"
    pyFile := "Lib/email/header.py"
    pyFns := ["make_header"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 5 paths, sha256=dc39880346d308b0)."
    source := "Lib/email/header.py:make_header"
    status := .proven
    prop := ``w17d_Lib_email_header_py_make_header_spec
    thm := some ``w17d_Lib_email_header_py_make_header_wp },
  { id := "bytecode-wp-w17d-Lib-email-header-py-Header---init--"
    pyFile := "Lib/email/header.py"
    pyFns := ["Header.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (9/14 non-trivial mutants killed, 16 paths, sha256=4ed3b1d4baf0c541)."
    source := "Lib/email/header.py:Header.__init__"
    status := .proven
    prop := ``w17d_Lib_email_header_py_Header___init___spec
    thm := some ``w17d_Lib_email_header_py_Header___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-header-py-Header---str--"
    pyFile := "Lib/email/header.py"
    pyFns := ["Header.__str__"]
    statement := "Certified bytecode WP with E37 blind external spec (8/16 non-trivial mutants killed, 2 paths, sha256=3dcce5aaed726fbe)."
    source := "Lib/email/header.py:Header.__str__"
    status := .proven
    prop := ``w17d_Lib_email_header_py_Header___str___spec
    thm := some ``w17d_Lib_email_header_py_Header___str___wp },
  { id := "bytecode-wp-w17d-Lib-email-header-py-Header--nonctext"
    pyFile := "Lib/email/header.py"
    pyFns := ["Header._nonctext"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=28383026b44c86e3)."
    source := "Lib/email/header.py:Header._nonctext"
    status := .proven
    prop := ``w17d_Lib_email_header_py_Header__nonctext_spec
    thm := some ``w17d_Lib_email_header_py_Header__nonctext_wp },
  { id := "bytecode-wp-w17d-Lib-email-headerregistry-py-BaseHeader-fold"
    pyFile := "Lib/email/headerregistry.py"
    pyFns := ["BaseHeader.fold"]
    statement := "Certified bytecode WP with E37 blind external spec (3/6 non-trivial mutants killed, 3 paths, sha256=5bd9180b5a400cfe)."
    source := "Lib/email/headerregistry.py:BaseHeader.fold"
    status := .proven
    prop := ``w17d_Lib_email_headerregistry_py_BaseHeader_fold_spec
    thm := some ``w17d_Lib_email_headerregistry_py_BaseHeader_fold_wp },
  { id := "bytecode-wp-w17d-Lib-email-headerregistry-py-HeaderRegistry---init--"
    pyFile := "Lib/email/headerregistry.py"
    pyFns := ["HeaderRegistry.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=2b34591500778815)."
    source := "Lib/email/headerregistry.py:HeaderRegistry.__init__"
    status := .proven
    prop := ``w17d_Lib_email_headerregistry_py_HeaderRegistry___init___spec
    thm := some ``w17d_Lib_email_headerregistry_py_HeaderRegistry___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-headerregistry-py-HeaderRegistry---getitem--"
    pyFile := "Lib/email/headerregistry.py"
    pyFns := ["HeaderRegistry.__getitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=6e7f1e54eb100ae0)."
    source := "Lib/email/headerregistry.py:HeaderRegistry.__getitem__"
    status := .proven
    prop := ``w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___spec
    thm := some ``w17d_Lib_email_headerregistry_py_HeaderRegistry___getitem___wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message---init--"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=bf6a94f683c82b2b)."
    source := "Lib/email/message.py:Message.__init__"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message___init___spec
    thm := some ``w17d_Lib_email_message_py_Message___init___wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message-set-payload"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.set_payload"]
    statement := "Certified bytecode WP with E37 blind external spec (9/12 non-trivial mutants killed, 12 paths, sha256=aa18beeda076ec3d)."
    source := "Lib/email/message.py:Message.set_payload"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message_set_payload_spec
    thm := some ``w17d_Lib_email_message_py_Message_set_payload_wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message-set-charset"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.set_charset"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 3 paths, sha256=2fd10a53622011f7)."
    source := "Lib/email/message.py:Message.set_charset"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message_set_charset_spec
    thm := some ``w17d_Lib_email_message_py_Message_set_charset_wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message---setitem--"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.__setitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (8/9 non-trivial mutants killed, 3 paths, sha256=915ee1a89809a9a9)."
    source := "Lib/email/message.py:Message.__setitem__"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message___setitem___spec
    thm := some ``w17d_Lib_email_message_py_Message___setitem___wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message---delitem--"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.__delitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=10687162de89c3ba)."
    source := "Lib/email/message.py:Message.__delitem__"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message___delitem___spec
    thm := some ``w17d_Lib_email_message_py_Message___delitem___wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message---contains--"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.__contains__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=7a84ee1b4a1aeaa2)."
    source := "Lib/email/message.py:Message.__contains__"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message___contains___spec
    thm := some ``w17d_Lib_email_message_py_Message___contains___wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message-get"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.get"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=f3a9ed4039b7f90c)."
    source := "Lib/email/message.py:Message.get"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message_get_spec
    thm := some ``w17d_Lib_email_message_py_Message_get_wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message-get-all"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.get_all"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=d15bbe7e0b1e88bd)."
    source := "Lib/email/message.py:Message.get_all"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message_get_all_spec
    thm := some ``w17d_Lib_email_message_py_Message_get_all_wp },
  { id := "bytecode-wp-w17d-Lib-email-message-py-Message-replace-header"
    pyFile := "Lib/email/message.py"
    pyFns := ["Message.replace_header"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=98a9ed306257b4f6)."
    source := "Lib/email/message.py:Message.replace_header"
    status := .proven
    prop := ``w17d_Lib_email_message_py_Message_replace_header_spec
    thm := some ``w17d_Lib_email_message_py_Message_replace_header_wp }
]

end PyLean.Bytecode.Wave17d
