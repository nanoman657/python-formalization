import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 9 (Wave9g): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave9g

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w9g_Lib__pyio_py_BufferedRWPair_read_code : Code :=
{
  name := "read"
  qualname := "BufferedRWPair.read"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["reader", "read"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_BufferedRWPair_read_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRWPair_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "reader" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg1 arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRWPair_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "reader" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "read" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.int (-1)]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRWPair_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "reader" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg1 arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRWPair_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "reader" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "read" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_BufferedRWPair_read_wp : w9g_Lib__pyio_py_BufferedRWPair_read_spec := by
  unfold w9g_Lib__pyio_py_BufferedRWPair_read_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_BufferedRandom_tell_code : Code :=
{
  name := "tell"
  qualname := "BufferedRandom.tell"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_write_buf", "BufferedWriter", "tell", "BufferedReader"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_BufferedRandom_tell_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_tell_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_write_buf" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 : Rt) (arg0 a2 g5 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_tell_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_write_buf" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "BufferedWriter" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getMethod ctx (g5) "tell" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg0]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 : Rt) (arg0 a2 g5 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_tell_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_write_buf" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "BufferedReader" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getMethod ctx (g5) "tell" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg0]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_BufferedRandom_tell_wp : w9g_Lib__pyio_py_BufferedRandom_tell_spec := by
  unfold w9g_Lib__pyio_py_BufferedRandom_tell_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_BufferedRandom_truncate_code : Code :=
{
  name := "truncate"
  qualname := "BufferedRandom.truncate"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["tell", "BufferedWriter", "truncate"]
  localsplusnames := #["self", "pos"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_BufferedRandom_truncate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "tell" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 : Rt) (arg1 arg0 m2 self3 call4 g6 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "tell" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "BufferedWriter" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getMethod ctx (g6) "truncate" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg0, call4]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "BufferedWriter" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 22 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (arg1 g1 m4 self5 arg0 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "BufferedWriter" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "truncate" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_BufferedRandom_truncate_wp : w9g_Lib__pyio_py_BufferedRandom_truncate_spec := by
  unfold w9g_Lib__pyio_py_BufferedRandom_truncate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_BufferedRandom_read_code : Code :=
{
  name := "read"
  qualname := "BufferedRandom.read"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["flush", "BufferedReader", "read"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_BufferedRandom_read_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 : Rt) (arg1 arg0 m2 self3 call4 g6 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "BufferedReader" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getMethod ctx (g6) "read" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg0, .int (-1)]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 : Rt) (arg1 arg0 m2 self3 call4 g6 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "BufferedReader" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getMethod ctx (g6) "read" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg0, arg1]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_BufferedRandom_read_wp : w9g_Lib__pyio_py_BufferedRandom_read_spec := by
  unfold w9g_Lib__pyio_py_BufferedRandom_read_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_BufferedRandom_write_code : Code :=
{
  name := "write"
  qualname := "BufferedRandom.write"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.int (1)]
  names := #["_read_buf", "_read_lock", "raw", "seek", "_read_pos", "len", "_reset_read_buf", "BufferedWriter", "write"]
  localsplusnames := #["self", "b"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 110 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 37 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[168, 65, 17, 66, 22, 5, 194, 22, 11, 66, 38, 9]
}

def w9g_Lib__pyio_py_BufferedRandom_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_read_buf" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt12 rt14 rt15 rt17 rt20 rt23 rt24 rt27 rt29 rt31 rt32 rt36 rt38 rt40 rt41 rt45 : Rt) (arg0 a2 a6 sm7 sself8 sm10 sself11 call13 a16 m18 self19 a21 g22 a25 call26 res28 call30 m33 self34 call35 call37 g39 m42 self43 arg1 call44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_read_buf" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_lock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "raw" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "seek" (rt15) = .ok (m18, self19) rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_pos" (rt17) = .ok a21 rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "len" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_buf" (rt23) = .ok a25 rt24) →
    (methodParts (g22) (rt24) = .ok none (rt24)) →
    (isFunction (g22) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [a25]) [] (rt24) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 10 (a21) (call26) (rt27) = .ok res28 rt29) →
    (methodParts (m18) (rt29) = .ok none (rt29)) →
    (isFunction (m18) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [res28, Val.int 1]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_reset_read_buf" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (methodParts (sm7) (rt36) = .ok none (rt36)) →
    (isFunction (sm7) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "BufferedWriter" r = .ok g39 { r with rt := rt40 }) →
    (∀ ctx, om.getMethod ctx (g39) "write" (rt40) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) [arg0, arg1]) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (call44) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 : Rt) (arg0 a2 g5 m8 self9 arg1 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_BufferedRandom_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_read_buf" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "BufferedWriter" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getMethod ctx (g5) "write" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg0, arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_BufferedRandom_write_wp : w9g_Lib__pyio_py_BufferedRandom_write_spec := by
  unfold w9g_Lib__pyio_py_BufferedRandom_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py__new_buffersize_code : Code :=
{
  name := "_new_buffersize"
  qualname := "_new_buffersize"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (65536), .int (256)]
  names := #["DEFAULT_BUFFER_SIZE"]
  localsplusnames := #["bytes_read", "addend"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 3 }, { op := .BINARY_OP, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py__new_buffersize_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py__new_buffersize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, evalCompareOp om ctx 148 (arg0) (.int (65536)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w9g_Lib__pyio_py__new_buffersize_wp : w9g_Lib__pyio_py__new_buffersize_spec := by
  unfold w9g_Lib__pyio_py__new_buffersize_spec
  intros
  bytecode_wp

def w9g_Lib__pyio_py_FileIO__dealloc_warn_code (k_2 : Val) : Code :=
{
  name := "_dealloc_warn"
  qualname := "FileIO._dealloc_warn"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.int (0), .str "unclosed file ", k_2]
  names := #["_fd", "_closefd", "closed", "warnings", "warn", "ResourceWarning"]
  localsplusnames := #["self", "source", "warnings"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 76 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 14 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_FileIO__dealloc_warn_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__dealloc_warn_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_fd" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w9g_Lib__pyio_py_FileIO__dealloc_warn_wp : w9g_Lib__pyio_py_FileIO__dealloc_warn_spec := by
  unfold w9g_Lib__pyio_py_FileIO__dealloc_warn_spec
  intros
  bytecode_wp

def w9g_Lib__pyio_py_FileIO___getstate___code : Code :=
{
  name := "__getstate__"
  qualname := "FileIO.__getstate__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "cannot pickle ", .str " object"]
  names := #["TypeError", "__class__", "__name__"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w9g_Lib__pyio_py_FileIO___getstate___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO___getstate___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "TypeError" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt12 : Rt) (g1 arg0 a4 a6 call9 ev11 : Val) (cv7 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO___getstate___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "TypeError" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "__name__" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.repr ctx (a6) (rt5) = .ok (.str cv7) rt8) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str (String.join (([Val.str "cannot pickle ", Val.str cv7, Val.str " object"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 37 } (ev11) (rt12)))

theorem w9g_Lib__pyio_py_FileIO___getstate___wp : w9g_Lib__pyio_py_FileIO___getstate___spec := by
  unfold w9g_Lib__pyio_py_FileIO___getstate___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO___repr___code : Code :=
{
  name := "__repr__"
  qualname := "FileIO.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str ".", .str "<%s [closed]>", .str "<", .str " name=", .str " mode=", .str " closefd=", .str ">", .str "<%s fd=%d mode=%r closefd=%r>"]
  names := #["__class__", "__module__", "__qualname__", "closed", "name", "mode", "_closefd", "AttributeError", "_fd"]
  localsplusnames := #["self", "class_name", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .BUILD_STRING, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST_LOAD_FAST, arg := 16 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 15, 12, 66, 2, 0, 194, 2, 53, 66, 58, 3, 194, 57, 1, 66, 58, 3]
}

def w9g_Lib__pyio_py_FileIO___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt16 rt18 : Rt) (arg0 a2 a4 a8 a10 a14 res17 : Val) (cv5 cv11 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__module__" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.str ctx (a4) (rt3) = .ok (.str cv5) rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "__qualname__" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.str ctx (a10) (rt9) = .ok (.str cv11) rt12) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "closed" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.binaryOp ctx 6 (.str "<%s [closed]>") (.str (String.join (([Val.str cv5, Val.str ".", Val.str cv11] : List Val).map fun | Val.str sv => sv | _ => ""))) (rt16) = .ok res17 rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (res17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt12 rt13 rt16 rt17 rt20 rt22 rt23 rt26 rt27 rt30 : Rt) (arg0 a2 a4 a8 a10 a14 a18 a24 a28 : Val) (cv5 cv11 cv19 cv21 cv25 cv29 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__module__" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.str ctx (a4) (rt3) = .ok (.str cv5) rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "__qualname__" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.str ctx (a10) (rt9) = .ok (.str cv11) rt12) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "closed" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt16) = .ok a18 rt17) →
    (2 < f.fast.size) →
    (∀ ctx, om.str ctx (.str (String.join (([Val.str cv5, Val.str ".", Val.str cv11] : List Val).map fun | Val.str sv => sv | _ => ""))) (rt17) = .ok (.str cv19) rt20) →
    (∀ ctx, om.repr ctx (a18) (rt20) = .ok (.str cv21) rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "mode" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.repr ctx (a24) (rt23) = .ok (.str cv25) rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "_closefd" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.repr ctx (a28) (rt27) = .ok (.str cv29) rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv19, Val.str " name=", Val.str cv21, Val.str " mode=", Val.str cv25, Val.str " closefd=", Val.str cv29, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO___repr___wp : w9g_Lib__pyio_py_FileIO___repr___spec := by
  unfold w9g_Lib__pyio_py_FileIO___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO__blksize_code : Code :=
{
  name := "_blksize"
  qualname := "FileIO._blksize"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none, .str "st_blksize"]
  names := #["_stat_atopen", "DEFAULT_BUFFER_SIZE", "getattr"]
  localsplusnames := #["self", "blksize"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_FileIO__blksize_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__blksize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__blksize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "DEFAULT_BUFFER_SIZE" r = .ok g3 { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (g3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 : Rt) (arg0 a2 g3 a6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__blksize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "getattr" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" (rt4) = .ok a6 rt5) →
    (methodParts (g3) (rt5) = .ok none (rt5)) →
    (isFunction (g3) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [a6, .str "st_blksize", Val.int 0]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call7) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt12 : Rt) (arg0 a2 g3 a6 call7 g11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__blksize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "getattr" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" (rt4) = .ok a6 rt5) →
    (methodParts (g3) (rt5) = .ok none (rt5)) →
    (isFunction (g3) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [a6, .str "st_blksize", Val.int 0]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "DEFAULT_BUFFER_SIZE" r = .ok g11 { r with rt := rt12 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (g11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO__blksize_wp : w9g_Lib__pyio_py_FileIO__blksize_spec := by
  unfold w9g_Lib__pyio_py_FileIO__blksize_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO_read_code : Code :=
{
  name := "read"
  qualname := "FileIO.read"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Read at most size bytes, returned as bytes.\n\nIf size is less than 0, read all bytes in the file making\nmultiple read calls. See ``FileIO.readall``.\n\nAttempts to make only one system call, retrying only per\nPEP 475 (EINTR). This means less data may be returned than\nrequested.\n\nIn non-blocking mode, returns None if no data is available.\nReturn an empty bytes object at EOF.\n"]
  names := #["_checkClosed", "_checkReadable", "readall", "os", "read", "_fd", "BlockingIOError"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[190, 32, 65, 31, 0, 193, 31, 11, 65, 46, 3, 193, 45, 1, 65, 46, 3]
}

def w9g_Lib__pyio_py_FileIO_read_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt15 : Rt) (arg0 m2 self3 call4 m7 self8 call9 arg1 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_checkReadable" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "readall" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO_read_wp : w9g_Lib__pyio_py_FileIO_read_spec := by
  unfold w9g_Lib__pyio_py_FileIO_read_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO_seek_code : Code :=
{
  name := "seek"
  qualname := "FileIO.seek"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Move to new file position.\n\nArgument offset is a byte count.  Optional argument whence defaults\nto SEEK_SET or 0 (offset from start of file, offset should be >= 0);\nother values are SEEK_CUR or 1 (move relative to current position,\npositive or negative), and SEEK_END or 2 (move relative to end of\nfile, usually negative, although many platforms allow seeking beyond\nthe end of a file).\n\nNote that not all file objects are seekable.\n", .str "an integer is required"]
  names := #["isinstance", "float", "TypeError", "_checkClosed", "os", "lseek", "_fd"]
  localsplusnames := #["self", "pos", "whence"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_FileIO_seek_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_seek_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg1 g3 call5 g9 call11 ev13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_seek_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "float" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "TypeError" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str "an integer is required"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call11) (Val.null) (rt12) = .error (.exc ev13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev13)) (excFinalRt P { f with instrPtr := 34 } (ev13) (rt14))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt16 rt18 rt21 : Rt) (g1 arg1 g3 call5 arg0 m10 self11 call12 g14 a17 a19 arg2 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_seek_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "float" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "os" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "lseek" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_fd" (rt16) = .ok a19 rt18) →
    (methodParts (a17) (rt18) = .ok none (rt18)) →
    (isFunction (a17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (a17) (withSelf (.null) [a19, arg1, arg2]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO_seek_wp : w9g_Lib__pyio_py_FileIO_seek_spec := by
  unfold w9g_Lib__pyio_py_FileIO_seek_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO_tell_code : Code :=
{
  name := "tell"
  qualname := "FileIO.tell"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "tell() -> int.  Current file position.\n\nCan raise OSError for non seekable files."]
  names := #["_checkClosed", "os", "lseek", "_fd", "SEEK_CUR"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_FileIO_tell_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_tell_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt13 rt15 : Rt) (arg0 m2 self3 call4 g6 a9 a11 g12 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_tell_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "os" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "lseek" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_fd" (rt8) = .ok a11 rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "SEEK_CUR" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (a9) (rt13) = .ok none (rt13)) →
    (isFunction (a9) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a9) (withSelf (.null) [a11, Val.int 0, g12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO_tell_wp : w9g_Lib__pyio_py_FileIO_tell_spec := by
  unfold w9g_Lib__pyio_py_FileIO_tell_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO_truncate_code : Code :=
{
  name := "truncate"
  qualname := "FileIO.truncate"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Truncate the file to at most size bytes.\n\nSize defaults to the current file position, as returned by tell().\nThe current file position is changed to the value of size.\n"]
  names := #["_checkClosed", "_checkWritable", "tell", "os", "ftruncate", "_fd", "_stat_atopen"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_FileIO_truncate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt15 rt17 rt18 rt20 rt23 rt24 : Rt) (arg0 m2 self3 call4 m7 self8 call9 arg1 m12 self13 call14 g16 a19 a21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_checkWritable" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "tell" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "os" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "ftruncate" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_fd" (rt18) = .ok a21 rt20) →
    (methodParts (a19) (rt20) = .ok none (rt20)) →
    (isFunction (a19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (a19) (withSelf (.null) [a21, call14]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_stat_atopen" (.none) (rt23) = .ok () rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (call14) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt12 rt13 rt15 rt18 rt19 : Rt) (arg0 m2 self3 call4 m7 self8 call9 arg1 g11 a14 a16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_checkWritable" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "os" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "ftruncate" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "_fd" (rt13) = .ok a16 rt15) →
    (methodParts (a14) (rt15) = .ok none (rt15)) →
    (isFunction (a14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a14) (withSelf (.null) [a16, arg1]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_stat_atopen" (.none) (rt18) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (arg1) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO_truncate_wp : w9g_Lib__pyio_py_FileIO_truncate_spec := by
  unfold w9g_Lib__pyio_py_FileIO_truncate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO_seekable_code : Code :=
{
  name := "seekable"
  qualname := "FileIO.seekable"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "True if file supports random-access."]
  names := #["_checkClosed", "_seekable", "tell", "OSError"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[161, 16, 65, 16, 0, 193, 16, 18, 65, 48, 3, 193, 47, 1, 65, 48, 3]
}

def w9g_Lib__pyio_py_FileIO_seekable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_seekable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt12 rt13 rt14 : Rt) (arg0 m2 self3 call4 a7 m9 self10 call11 a15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_seekable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_seekable" (rt5) = .ok a7 rt6) →
    (a7 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "tell" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_seekable" (.bool true) (rt12) = .ok () rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "_seekable" (rt13) = .ok a15 rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (a15) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 : Rt) (arg0 m2 self3 call4 a7 a9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_seekable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkClosed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_seekable" (rt5) = .ok a7 rt6) →
    (a7 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_seekable" (rt6) = .ok a9 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (a9) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO_seekable_wp : w9g_Lib__pyio_py_FileIO_seekable_spec := by
  unfold w9g_Lib__pyio_py_FileIO_seekable_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO__isatty_open_only_code : Code :=
{
  name := "_isatty_open_only"
  qualname := "FileIO._isatty_open_only"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Checks whether the file is a TTY using an open-only optimization.\n\nTTYs are always character devices. If the interpreter knows a file is\nnot a character device when it would call ``isatty``, can skip that\ncall. Inside ``open()``  there is a fresh stat result that contains that\ninformation. Use the stat result to skip a system call. Outside of that\ncontext TOCTOU issues (the fd could be arbitrarily modified by\nsurrounding code).\n"]
  names := #["_stat_atopen", "stat", "S_ISCHR", "st_mode", "os", "isatty", "_fd"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_FileIO__isatty_open_only_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__isatty_open_only_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 : Rt) (arg0 a2 g3 a6 a8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__isatty_open_only_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "os" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "isatty" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_fd" (rt5) = .ok a8 rt7) →
    (methodParts (a6) (rt7) = .ok none (rt7)) →
    (isFunction (a6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) [a8]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt9 rt12 rt14 rt16 rt17 rt19 rt22 : Rt) (arg0 a2 g3 a6 a8 a10 call11 g15 a18 a20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__isatty_open_only_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "stat" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "S_ISCHR" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "st_mode" (rt7) = .ok a10 rt9) →
    (methodParts (a6) (rt9) = .ok none (rt9)) →
    (isFunction (a6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) [a10]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "os" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "isatty" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_fd" (rt17) = .ok a20 rt19) →
    (methodParts (a18) (rt19) = .ok none (rt19)) →
    (isFunction (a18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) [a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt9 rt12 rt14 : Rt) (arg0 a2 g3 a6 a8 a10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO__isatty_open_only_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "stat" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "S_ISCHR" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_stat_atopen" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "st_mode" (rt7) = .ok a10 rt9) →
    (methodParts (a6) (rt9) = .ok none (rt9)) →
    (isFunction (a6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) [a10]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.bool false) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO__isatty_open_only_wp : w9g_Lib__pyio_py_FileIO__isatty_open_only_spec := by
  unfold w9g_Lib__pyio_py_FileIO__isatty_open_only_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_FileIO_mode_code : Code :=
{
  name := "mode"
  qualname := "FileIO.mode"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.str "String giving the file mode", .str "xb+", .str "xb", .str "ab+", .str "ab", .str "wb+", .str "rb+", .str "rb", .str "wb"]
  names := #["_created", "_readable", "_appending", "_writable", "_truncate"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_FileIO_mode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.str "xb+") { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.str "xb") { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 : Rt) (arg0 a2 a6 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_appending" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok true rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.str "ab+") { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 : Rt) (arg0 a2 a6 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_appending" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.str "ab") { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 : Rt) (arg0 a2 a6 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_appending" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str "wb") { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 : Rt) (arg0 a2 a6 a10 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_appending" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_writable" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.str "rb") { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt20 : Rt) (arg0 a2 a6 a10 a14 a18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_appending" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_writable" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_truncate" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok true rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.str "wb+") { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt13 rt16 rt17 rt20 : Rt) (arg0 a2 a6 a10 a14 a18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_FileIO_mode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_created" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_appending" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_readable" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_writable" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_truncate" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.str "rb+") { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_FileIO_mode_wp : w9g_Lib__pyio_py_FileIO_mode_spec := by
  unfold w9g_Lib__pyio_py_FileIO_mode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOBase_read_code : Code :=
{
  name := "read"
  qualname := "TextIOBase.read"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Read at most size characters from stream, where size is an int.\n\nRead from underlying buffer until we have size characters or we hit\nEOF.  If size is negative or omitted, read until EOF.\n\nReturns a string.\n", .str "read"]
  names := #["_unsupported"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOBase_read_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "read"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOBase_read_wp : w9g_Lib__pyio_py_TextIOBase_read_spec := by
  unfold w9g_Lib__pyio_py_TextIOBase_read_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOBase_write_code : Code :=
{
  name := "write"
  qualname := "TextIOBase.write"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Write string s to stream and returning an int.", .str "write"]
  names := #["_unsupported"]
  localsplusnames := #["self", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOBase_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "write"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOBase_write_wp : w9g_Lib__pyio_py_TextIOBase_write_spec := by
  unfold w9g_Lib__pyio_py_TextIOBase_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOBase_truncate_code : Code :=
{
  name := "truncate"
  qualname := "TextIOBase.truncate"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Truncate size to pos, where pos is an int.", .str "truncate"]
  names := #["_unsupported"]
  localsplusnames := #["self", "pos"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOBase_truncate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "truncate"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOBase_truncate_wp : w9g_Lib__pyio_py_TextIOBase_truncate_spec := by
  unfold w9g_Lib__pyio_py_TextIOBase_truncate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOBase_readline_code : Code :=
{
  name := "readline"
  qualname := "TextIOBase.readline"
  flags := 201326595
  argcount := 2
  posonlyargcount := 2
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Read until newline or EOF.\n\nReturns an empty string if EOF is hit immediately.\n", .str "readline"]
  names := #["_unsupported"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOBase_readline_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "readline"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOBase_readline_wp : w9g_Lib__pyio_py_TextIOBase_readline_spec := by
  unfold w9g_Lib__pyio_py_TextIOBase_readline_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOBase_detach_code : Code :=
{
  name := "detach"
  qualname := "TextIOBase.detach"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nSeparate the underlying buffer from the TextIOBase and return it.\n\nAfter the underlying buffer has been detached, the TextIO is in an\nunusable state.\n", .str "detach"]
  names := #["_unsupported"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOBase_detach_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_detach_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOBase_detach_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unsupported" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "detach"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOBase_detach_wp : w9g_Lib__pyio_py_TextIOBase_detach_spec := by
  unfold w9g_Lib__pyio_py_TextIOBase_detach_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_code (k_1 : Val) : Code :=
{
  name := "newlines"
  qualname := "IncrementalNewlineDecoder.newlines"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none, k_1]
  names := #["seennl"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "seennl" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 res3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "seennl" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 26 (k_1) (a2) (rt1) = .ok res3 rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (res3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_wp : w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_spec := by
  unfold w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOWrapper___init___code : Code :=
{
  name := "__init__"
  qualname := "TextIOWrapper.__init__"
  flags := 134217731
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "locale", .str "invalid encoding: %r", .str "%r is not a text encoding", .str "strict", .str "invalid errors: %r", .str "read1"]
  names := #["_check_newline", "text_encoding", "_get_locale_encoding", "isinstance", "str", "ValueError", "codecs", "lookup", "_is_text_encoding", "LookupError", "_CHECK_ERRORS", "lookup_error", "_buffer", "_decoded_chars", "_decoded_chars_used", "_snapshot", "buffer", "seekable", "_seekable", "_telling", "hasattr", "_has_read1", "_configure"]
  localsplusnames := #["self", "buffer", "encoding", "errors", "newline", "line_buffering", "write_through", "msg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 114 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 74 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOWrapper___init___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_check_newline" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w9g_Lib__pyio_py_TextIOWrapper___init___wp : w9g_Lib__pyio_py_TextIOWrapper___init___spec := by
  unfold w9g_Lib__pyio_py_TextIOWrapper___init___spec
  intros
  bytecode_wp

def w9g_Lib__pyio_py_TextIOWrapper_close_code : Code :=
{
  name := "close"
  qualname := "TextIOWrapper.close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["buffer", "closed", "flush", "close"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[163, 16, 65, 19, 0, 193, 19, 28, 65, 47, 3]
}

def w9g_Lib__pyio_py_TextIOWrapper_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "closed" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt11 rt12 rt14 rt18 : Rt) (arg0 a2 a4 m8 self9 call10 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "closed" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "close" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOWrapper_close_wp : w9g_Lib__pyio_py_TextIOWrapper_close_spec := by
  unfold w9g_Lib__pyio_py_TextIOWrapper_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_code : Code :=
{
  name := "_rewind_decoded_chars"
  qualname := "TextIOWrapper._rewind_decoded_chars"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Rewind the _decoded_chars buffer.", .str "rewind decoded_chars out of bounds"]
  names := #["_decoded_chars_used", "AssertionError"]
  localsplusnames := #["self", "n"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_decoded_chars_used" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_wp : w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_spec := by
  unfold w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_spec
  intros
  bytecode_wp

def w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_code : Code :=
{
  name := "_pack_cookie"
  qualname := "TextIOWrapper._pack_cookie"
  flags := 134217731
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (64), .int (256)]
  names := #["bool"]
  localsplusnames := #["self", "position", "dec_flags", "bytes_to_feed", "need_eof", "chars_to_skip"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_SMALL_INT, arg := 64 }, { op := .BINARY_OP, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 128 }, { op := .BINARY_OP, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 192 }, { op := .BINARY_OP, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.binaryOp ctx 3 (arg2) (Val.int 64) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (arg1 arg2 res1 res3 arg3 res5 res7 arg5 res9 res11 g13 arg4 call15 res17 res19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (∀ ctx, om.binaryOp ctx 3 (arg2) (Val.int 64) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    (∀ ctx, om.binaryOp ctx 7 (arg1) (res1) (rt2) = .ok res3 rt4) →
    (∀ ctx, om.binaryOp ctx 3 (arg3) (Val.int 128) (rt4) = .ok res5 rt6) →
    (∀ ctx, om.binaryOp ctx 7 (res3) (res5) (rt6) = .ok res7 rt8) →
    (∀ ctx, om.binaryOp ctx 3 (arg5) (Val.int 192) (rt8) = .ok res9 rt10) →
    (∀ ctx, om.binaryOp ctx 7 (res7) (res9) (rt10) = .ok res11 rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "bool" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg4]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 3 (call15) (.int (256)) (rt16) = .ok res17 rt18) →
    (∀ ctx, om.binaryOp ctx 7 (res11) (res17) (rt18) = .ok res19 rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (res19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_wp : w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_spec := by
  unfold w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOWrapper_truncate_code : Code :=
{
  name := "truncate"
  qualname := "TextIOWrapper.truncate"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["flush", "tell", "buffer", "truncate"]
  localsplusnames := #["self", "pos"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOWrapper_truncate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "flush" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt13 rt17 : Rt) (arg0 m2 self3 call4 arg1 m7 self8 call9 a12 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "flush" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "tell" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "truncate" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [call9]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt12 : Rt) (arg0 m2 self3 call4 arg1 a7 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_truncate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "flush" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "truncate" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg1]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOWrapper_truncate_wp : w9g_Lib__pyio_py_TextIOWrapper_truncate_spec := by
  unfold w9g_Lib__pyio_py_TextIOWrapper_truncate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOWrapper_detach_code : Code :=
{
  name := "detach"
  qualname := "TextIOWrapper.detach"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none, .str "buffer is already detached"]
  names := #["buffer", "ValueError", "flush", "_buffer"]
  localsplusnames := #["self", "buffer"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w9g_Lib__pyio_py_TextIOWrapper_detach_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_detach_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 : Rt) (arg0 a2 g3 call5 ev7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_detach_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [.str "buffer is already detached"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call5) (Val.null) (rt6) = .error (.exc ev7) rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 26 } (ev7) (rt8))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 : Rt) (arg0 a2 m4 self5 call6 a9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_detach_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt7) = .ok a9 rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt8) = .ok () rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (a9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w9g_Lib__pyio_py_TextIOWrapper_detach_wp : w9g_Lib__pyio_py_TextIOWrapper_detach_spec := by
  unfold w9g_Lib__pyio_py_TextIOWrapper_detach_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w9g_Lib__pyio_py_TextIOWrapper_read_code (k_3 : Val) : Code :=
{
  name := "read"
  qualname := "TextIOWrapper.read"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none, .str " is not an integer", .str "Read returned None.", k_3]
  names := #["_checkReadable", "__index__", "AttributeError", "TypeError", "_decoder", "_get_decoder", "buffer", "read", "BlockingIOError", "_get_decoded_chars", "decode", "_snapshot", "_set_decoded_chars", "len", "_read_chunk"]
  localsplusnames := #["self", "size", "size_index", "decoder", "chunk", "result", "eof"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 20 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 122 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 63 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_BACKWARD, arg := 86 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[154, 12, 68, 60, 0, 196, 60, 27, 69, 23, 3]
}

def w9g_Lib__pyio_py_TextIOWrapper_read_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w9g_Lib__pyio_py_TextIOWrapper_read_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_checkReadable" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w9g_Lib__pyio_py_TextIOWrapper_read_wp : w9g_Lib__pyio_py_TextIOWrapper_read_spec := by
  unfold w9g_Lib__pyio_py_TextIOWrapper_read_spec
  intros
  bytecode_wp

def entries : List Entry := [
  { id := "bytecode-wp-w9g-Lib--pyio-py-BufferedRWPair-read"
    pyFile := "Lib/_pyio.py"
    pyFns := ["BufferedRWPair.read"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=6939499d32fc2726)."
    source := "Lib/_pyio.py:BufferedRWPair.read"
    status := .proven
    prop := ``w9g_Lib__pyio_py_BufferedRWPair_read_spec
    thm := some ``w9g_Lib__pyio_py_BufferedRWPair_read_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-BufferedRandom-tell"
    pyFile := "Lib/_pyio.py"
    pyFns := ["BufferedRandom.tell"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=c396d470efa7a228)."
    source := "Lib/_pyio.py:BufferedRandom.tell"
    status := .proven
    prop := ``w9g_Lib__pyio_py_BufferedRandom_tell_spec
    thm := some ``w9g_Lib__pyio_py_BufferedRandom_tell_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-BufferedRandom-truncate"
    pyFile := "Lib/_pyio.py"
    pyFns := ["BufferedRandom.truncate"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=5057e440bef6ae7f)."
    source := "Lib/_pyio.py:BufferedRandom.truncate"
    status := .proven
    prop := ``w9g_Lib__pyio_py_BufferedRandom_truncate_spec
    thm := some ``w9g_Lib__pyio_py_BufferedRandom_truncate_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-BufferedRandom-read"
    pyFile := "Lib/_pyio.py"
    pyFns := ["BufferedRandom.read"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=05791db42d31ee40)."
    source := "Lib/_pyio.py:BufferedRandom.read"
    status := .proven
    prop := ``w9g_Lib__pyio_py_BufferedRandom_read_spec
    thm := some ``w9g_Lib__pyio_py_BufferedRandom_read_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-BufferedRandom-write"
    pyFile := "Lib/_pyio.py"
    pyFns := ["BufferedRandom.write"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=d628030cb93a18c0)."
    source := "Lib/_pyio.py:BufferedRandom.write"
    status := .proven
    prop := ``w9g_Lib__pyio_py_BufferedRandom_write_spec
    thm := some ``w9g_Lib__pyio_py_BufferedRandom_write_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py--new-buffersize"
    pyFile := "Lib/_pyio.py"
    pyFns := ["_new_buffersize"]
    statement := "Certified bytecode WP with E37 blind external spec (7/10 non-trivial mutants killed, 1 paths, sha256=9577f9740455cab8)."
    source := "Lib/_pyio.py:_new_buffersize"
    status := .proven
    prop := ``w9g_Lib__pyio_py__new_buffersize_spec
    thm := some ``w9g_Lib__pyio_py__new_buffersize_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO--dealloc-warn"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO._dealloc_warn"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 1 paths, sha256=0d50aa02c58f4e43)."
    source := "Lib/_pyio.py:FileIO._dealloc_warn"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO__dealloc_warn_spec
    thm := some ``w9g_Lib__pyio_py_FileIO__dealloc_warn_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO---getstate--"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.__getstate__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=6a5460450fe02bc9)."
    source := "Lib/_pyio.py:FileIO.__getstate__"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO___getstate___spec
    thm := some ``w9g_Lib__pyio_py_FileIO___getstate___wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO---repr--"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/9 non-trivial mutants killed, 3 paths, sha256=479c70b7b9410427)."
    source := "Lib/_pyio.py:FileIO.__repr__"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO___repr___spec
    thm := some ``w9g_Lib__pyio_py_FileIO___repr___wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO--blksize"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO._blksize"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 4 paths, sha256=1c08dec2a9b18f1f)."
    source := "Lib/_pyio.py:FileIO._blksize"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO__blksize_spec
    thm := some ``w9g_Lib__pyio_py_FileIO__blksize_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO-read"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.read"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=e06df85e50a86af6)."
    source := "Lib/_pyio.py:FileIO.read"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO_read_spec
    thm := some ``w9g_Lib__pyio_py_FileIO_read_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO-seek"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.seek"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=9267c2bf93e6d278)."
    source := "Lib/_pyio.py:FileIO.seek"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO_seek_spec
    thm := some ``w9g_Lib__pyio_py_FileIO_seek_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO-tell"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.tell"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=b13e709488f0ddec)."
    source := "Lib/_pyio.py:FileIO.tell"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO_tell_spec
    thm := some ``w9g_Lib__pyio_py_FileIO_tell_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO-truncate"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.truncate"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=a94a04a57934fc05)."
    source := "Lib/_pyio.py:FileIO.truncate"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO_truncate_spec
    thm := some ``w9g_Lib__pyio_py_FileIO_truncate_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO-seekable"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.seekable"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=fdcf89150668cb48)."
    source := "Lib/_pyio.py:FileIO.seekable"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO_seekable_spec
    thm := some ``w9g_Lib__pyio_py_FileIO_seekable_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO--isatty-open-only"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO._isatty_open_only"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=2b477cdc0ce82ca0)."
    source := "Lib/_pyio.py:FileIO._isatty_open_only"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO__isatty_open_only_spec
    thm := some ``w9g_Lib__pyio_py_FileIO__isatty_open_only_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-FileIO-mode"
    pyFile := "Lib/_pyio.py"
    pyFns := ["FileIO.mode"]
    statement := "Certified bytecode WP with E37 blind external spec (15/15 non-trivial mutants killed, 9 paths, sha256=bf4b4dc3b6b9a515)."
    source := "Lib/_pyio.py:FileIO.mode"
    status := .proven
    prop := ``w9g_Lib__pyio_py_FileIO_mode_spec
    thm := some ``w9g_Lib__pyio_py_FileIO_mode_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOBase-read"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOBase.read"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=6d5e80d5e7c6adc3)."
    source := "Lib/_pyio.py:TextIOBase.read"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOBase_read_spec
    thm := some ``w9g_Lib__pyio_py_TextIOBase_read_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOBase-write"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOBase.write"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=6d5e80d5e7c6adc3)."
    source := "Lib/_pyio.py:TextIOBase.write"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOBase_write_spec
    thm := some ``w9g_Lib__pyio_py_TextIOBase_write_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOBase-truncate"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOBase.truncate"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=6d5e80d5e7c6adc3)."
    source := "Lib/_pyio.py:TextIOBase.truncate"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOBase_truncate_spec
    thm := some ``w9g_Lib__pyio_py_TextIOBase_truncate_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOBase-readline"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOBase.readline"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=6d5e80d5e7c6adc3)."
    source := "Lib/_pyio.py:TextIOBase.readline"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOBase_readline_spec
    thm := some ``w9g_Lib__pyio_py_TextIOBase_readline_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOBase-detach"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOBase.detach"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=6d5e80d5e7c6adc3)."
    source := "Lib/_pyio.py:TextIOBase.detach"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOBase_detach_spec
    thm := some ``w9g_Lib__pyio_py_TextIOBase_detach_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-IncrementalNewlineDecoder-newlines"
    pyFile := "Lib/_pyio.py"
    pyFns := ["IncrementalNewlineDecoder.newlines"]
    statement := "Certified bytecode WP with E37 blind external spec (7/12 non-trivial mutants killed, 2 paths, sha256=282d75d277062243)."
    source := "Lib/_pyio.py:IncrementalNewlineDecoder.newlines"
    status := .proven
    prop := ``w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_spec
    thm := some ``w9g_Lib__pyio_py_IncrementalNewlineDecoder_newlines_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOWrapper---init--"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOWrapper.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (8/16 non-trivial mutants killed, 1 paths, sha256=f4116492950d023e)."
    source := "Lib/_pyio.py:TextIOWrapper.__init__"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOWrapper___init___spec
    thm := some ``w9g_Lib__pyio_py_TextIOWrapper___init___wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOWrapper-close"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOWrapper.close"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=bb3f8a6710a4976b)."
    source := "Lib/_pyio.py:TextIOWrapper.close"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOWrapper_close_spec
    thm := some ``w9g_Lib__pyio_py_TextIOWrapper_close_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOWrapper--rewind-decoded-chars"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOWrapper._rewind_decoded_chars"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 1 paths, sha256=4b3efc7f62319d8a)."
    source := "Lib/_pyio.py:TextIOWrapper._rewind_decoded_chars"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_spec
    thm := some ``w9g_Lib__pyio_py_TextIOWrapper__rewind_decoded_chars_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOWrapper--pack-cookie"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOWrapper._pack_cookie"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 2 paths, sha256=addb39a913e3728e)."
    source := "Lib/_pyio.py:TextIOWrapper._pack_cookie"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_spec
    thm := some ``w9g_Lib__pyio_py_TextIOWrapper__pack_cookie_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOWrapper-truncate"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOWrapper.truncate"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=c6e2dc3e204fed9a)."
    source := "Lib/_pyio.py:TextIOWrapper.truncate"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOWrapper_truncate_spec
    thm := some ``w9g_Lib__pyio_py_TextIOWrapper_truncate_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOWrapper-detach"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOWrapper.detach"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=bf2e2a283a1e0abd)."
    source := "Lib/_pyio.py:TextIOWrapper.detach"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOWrapper_detach_spec
    thm := some ``w9g_Lib__pyio_py_TextIOWrapper_detach_wp },
  { id := "bytecode-wp-w9g-Lib--pyio-py-TextIOWrapper-read"
    pyFile := "Lib/_pyio.py"
    pyFns := ["TextIOWrapper.read"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 1 paths, sha256=eef8f5e463627739)."
    source := "Lib/_pyio.py:TextIOWrapper.read"
    status := .proven
    prop := ``w9g_Lib__pyio_py_TextIOWrapper_read_spec
    thm := some ``w9g_Lib__pyio_py_TextIOWrapper_read_wp }
]

end PyLean.Bytecode.Wave9g
