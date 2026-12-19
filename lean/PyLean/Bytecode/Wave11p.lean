import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 11 (Wave11p): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave11p

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w11p_Lib_multiprocessing_managers_py_Array_code : Code :=
{
  name := "Array"
  qualname := "Array"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["array"]
  localsplusnames := #["typecode", "sequence", "lock"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_Array_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_Array_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "array" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 arg0 arg1 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_Array_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "array" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "array" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0, arg1]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_Array_wp : w11p_Lib_multiprocessing_managers_py_Array_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_Array_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___code : Code :=
{
  name := "__next__"
  qualname := "IteratorProxy.__next__"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "__next__"]
  names := #["_callmethod"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "__next__", arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___wp : w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_code : Code :=
{
  name := "send"
  qualname := "IteratorProxy.send"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "send"]
  names := #["_callmethod"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "send", arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_wp : w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_code : Code :=
{
  name := "throw"
  qualname := "IteratorProxy.throw"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "throw"]
  names := #["_callmethod"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "throw", arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_wp : w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_code : Code :=
{
  name := "close"
  qualname := "IteratorProxy.close"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "close"]
  names := #["_callmethod"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "close", arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_wp : w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_code : Code :=
{
  name := "acquire"
  qualname := "AcquirerProxy.acquire"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, .str "acquire"]
  names := #["_callmethod"]
  localsplusnames := #["self", "blocking", "timeout", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple [arg1].toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg2 arg1 arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple [arg1].toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "acquire", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple [arg1, arg2].toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 13 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg2 arg1 arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple [arg1, arg2].toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "acquire", .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_wp : w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_code : Code :=
{
  name := "release"
  qualname := "AcquirerProxy.release"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "release"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "release"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_wp : w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_code : Code :=
{
  name := "locked"
  qualname := "AcquirerProxy.locked"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "locked"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "locked"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_wp : w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___code : Code :=
{
  name := "__enter__"
  qualname := "AcquirerProxy.__enter__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "acquire"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "acquire"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___wp : w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___code : Code :=
{
  name := "__exit__"
  qualname := "AcquirerProxy.__exit__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "release"]
  names := #["_callmethod"]
  localsplusnames := #["self", "exc_type", "exc_val", "exc_tb"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "release"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___wp : w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_code : Code :=
{
  name := "wait"
  qualname := "ConditionProxy.wait"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "wait"]
  names := #["_callmethod"]
  localsplusnames := #["self", "timeout"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "wait", .ref (rt1).heap.size]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_wp : w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_code : Code :=
{
  name := "notify"
  qualname := "ConditionProxy.notify"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "notify"]
  names := #["_callmethod"]
  localsplusnames := #["self", "n"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "notify", .ref (rt1).heap.size]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_wp : w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_code : Code :=
{
  name := "notify_all"
  qualname := "ConditionProxy.notify_all"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "notify_all"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "notify_all"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_wp : w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_code : Code :=
{
  name := "is_set"
  qualname := "EventProxy.is_set"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "is_set"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "is_set"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_wp : w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_EventProxy_set_code : Code :=
{
  name := "set"
  qualname := "EventProxy.set"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "set"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_EventProxy_set_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "set"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_EventProxy_set_wp : w11p_Lib_multiprocessing_managers_py_EventProxy_set_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_EventProxy_set_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_EventProxy_clear_code : Code :=
{
  name := "clear"
  qualname := "EventProxy.clear"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "clear"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_EventProxy_clear_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "clear"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_EventProxy_clear_wp : w11p_Lib_multiprocessing_managers_py_EventProxy_clear_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_EventProxy_clear_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_EventProxy_wait_code : Code :=
{
  name := "wait"
  qualname := "EventProxy.wait"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "wait"]
  names := #["_callmethod"]
  localsplusnames := #["self", "timeout"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_EventProxy_wait_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_wait_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_EventProxy_wait_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "wait", .ref (rt1).heap.size]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_EventProxy_wait_wp : w11p_Lib_multiprocessing_managers_py_EventProxy_wait_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_EventProxy_wait_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_code : Code :=
{
  name := "wait"
  qualname := "BarrierProxy.wait"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "wait"]
  names := #["_callmethod"]
  localsplusnames := #["self", "timeout"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "wait", .ref (rt1).heap.size]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_wp : w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_code : Code :=
{
  name := "abort"
  qualname := "BarrierProxy.abort"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "abort"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "abort"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_wp : w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_code : Code :=
{
  name := "reset"
  qualname := "BarrierProxy.reset"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "reset"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "reset"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_wp : w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_code (k_1 : Val) : Code :=
{
  name := "parties"
  qualname := "BarrierProxy.parties"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "__getattribute__", k_1]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (k_1 arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "__getattribute__", k_1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_wp : w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_code (k_1 : Val) : Code :=
{
  name := "n_waiting"
  qualname := "BarrierProxy.n_waiting"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "__getattribute__", k_1]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (k_1 arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "__getattribute__", k_1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_wp : w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_code (k_1 : Val) : Code :=
{
  name := "broken"
  qualname := "BarrierProxy.broken"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "__getattribute__", k_1]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (k_1 arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "__getattribute__", k_1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_wp : w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___code : Code :=
{
  name := "__getattr__"
  qualname := "NamespaceProxy.__getattr__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0), .str "_", .str "_callmethod", .str "__getattribute__"]
  names := #["object", "__getattribute__"]
  localsplusnames := #["self", "key", "callmethod"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___wp : w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___spec
  intros
  bytecode_wp


def w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___code : Code :=
{
  name := "__setattr__"
  qualname := "NamespaceProxy.__setattr__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0), .str "_", .str "_callmethod", .str "__setattr__"]
  names := #["object", "__setattr__", "__getattribute__"]
  localsplusnames := #["self", "key", "value", "callmethod"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___wp : w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___spec
  intros
  bytecode_wp


def w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___code : Code :=
{
  name := "__delattr__"
  qualname := "NamespaceProxy.__delattr__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0), .str "_", .str "_callmethod", .str "__delattr__"]
  names := #["object", "__delattr__", "__getattribute__"]
  localsplusnames := #["self", "key", "callmethod"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___wp : w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___spec
  intros
  bytecode_wp


def w11p_Lib_multiprocessing_managers_py_ValueProxy_get_code : Code :=
{
  name := "get"
  qualname := "ValueProxy.get"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "get"]
  names := #["_callmethod"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_ValueProxy_get_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ValueProxy_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ValueProxy_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "get"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_ValueProxy_get_wp : w11p_Lib_multiprocessing_managers_py_ValueProxy_get_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_ValueProxy_get_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_ValueProxy_set_code : Code :=
{
  name := "set"
  qualname := "ValueProxy.set"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "set"]
  names := #["_callmethod"]
  localsplusnames := #["self", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_ValueProxy_set_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ValueProxy_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ValueProxy_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "set", .ref (rt1).heap.size]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_ValueProxy_set_wp : w11p_Lib_multiprocessing_managers_py_ValueProxy_set_spec := by
  unfold w11p_Lib_multiprocessing_managers_py_ValueProxy_set_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___code : Code :=
{
  name := "__iadd__"
  qualname := "ListProxy.__iadd__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "extend"]
  names := #["_callmethod"]
  localsplusnames := #["self", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "extend", .ref (rt1).heap.size]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (arg0) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___wp : w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w11p_Lib_multiprocessing_managers_py_ListProxy___imul___code : Code :=
{
  name := "__imul__"
  qualname := "ListProxy.__imul__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "__imul__"]
  names := #["_callmethod"]
  localsplusnames := #["self", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11p_Lib_multiprocessing_managers_py_ListProxy___imul___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ListProxy___imul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11p_Lib_multiprocessing_managers_py_ListProxy___imul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_callmethod" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "__imul__", .ref (rt1).heap.size]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (arg0) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w11p_Lib_multiprocessing_managers_py_ListProxy___imul___wp : w11p_Lib_multiprocessing_managers_py_ListProxy___imul___spec := by
  unfold w11p_Lib_multiprocessing_managers_py_ListProxy___imul___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-Array"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["Array"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=831e3780453a827e)."
    source := "Lib/multiprocessing/managers.py:Array"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_Array_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_Array_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-IteratorProxy---next--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["IteratorProxy.__next__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f0d1d4596a213ce3)."
    source := "Lib/multiprocessing/managers.py:IteratorProxy.__next__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_IteratorProxy___next___wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-IteratorProxy-send"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["IteratorProxy.send"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f0d1d4596a213ce3)."
    source := "Lib/multiprocessing/managers.py:IteratorProxy.send"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_IteratorProxy_send_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-IteratorProxy-throw"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["IteratorProxy.throw"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f0d1d4596a213ce3)."
    source := "Lib/multiprocessing/managers.py:IteratorProxy.throw"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_IteratorProxy_throw_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-IteratorProxy-close"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["IteratorProxy.close"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f0d1d4596a213ce3)."
    source := "Lib/multiprocessing/managers.py:IteratorProxy.close"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_IteratorProxy_close_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-AcquirerProxy-acquire"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["AcquirerProxy.acquire"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=23ae3081cf1569b8)."
    source := "Lib/multiprocessing/managers.py:AcquirerProxy.acquire"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy_acquire_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-AcquirerProxy-release"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["AcquirerProxy.release"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:AcquirerProxy.release"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy_release_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-AcquirerProxy-locked"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["AcquirerProxy.locked"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:AcquirerProxy.locked"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy_locked_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-AcquirerProxy---enter--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["AcquirerProxy.__enter__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:AcquirerProxy.__enter__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy___enter___wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-AcquirerProxy---exit--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["AcquirerProxy.__exit__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:AcquirerProxy.__exit__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_AcquirerProxy___exit___wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-ConditionProxy-wait"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["ConditionProxy.wait"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=9c93a7206aa93342)."
    source := "Lib/multiprocessing/managers.py:ConditionProxy.wait"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_ConditionProxy_wait_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-ConditionProxy-notify"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["ConditionProxy.notify"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=9c93a7206aa93342)."
    source := "Lib/multiprocessing/managers.py:ConditionProxy.notify"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-ConditionProxy-notify-all"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["ConditionProxy.notify_all"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:ConditionProxy.notify_all"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_ConditionProxy_notify_all_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-EventProxy-is-set"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["EventProxy.is_set"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:EventProxy.is_set"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_EventProxy_is_set_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-EventProxy-set"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["EventProxy.set"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:EventProxy.set"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_EventProxy_set_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_EventProxy_set_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-EventProxy-clear"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["EventProxy.clear"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:EventProxy.clear"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_EventProxy_clear_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_EventProxy_clear_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-EventProxy-wait"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["EventProxy.wait"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=9c93a7206aa93342)."
    source := "Lib/multiprocessing/managers.py:EventProxy.wait"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_EventProxy_wait_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_EventProxy_wait_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-BarrierProxy-wait"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["BarrierProxy.wait"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=9c93a7206aa93342)."
    source := "Lib/multiprocessing/managers.py:BarrierProxy.wait"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_wait_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-BarrierProxy-abort"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["BarrierProxy.abort"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:BarrierProxy.abort"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_abort_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-BarrierProxy-reset"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["BarrierProxy.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:BarrierProxy.reset"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_reset_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-BarrierProxy-parties"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["BarrierProxy.parties"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3e3d2aac2e235ee9)."
    source := "Lib/multiprocessing/managers.py:BarrierProxy.parties"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_parties_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-BarrierProxy-n-waiting"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["BarrierProxy.n_waiting"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3e3d2aac2e235ee9)."
    source := "Lib/multiprocessing/managers.py:BarrierProxy.n_waiting"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_n_waiting_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-BarrierProxy-broken"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["BarrierProxy.broken"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3e3d2aac2e235ee9)."
    source := "Lib/multiprocessing/managers.py:BarrierProxy.broken"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_BarrierProxy_broken_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-NamespaceProxy---getattr--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["NamespaceProxy.__getattr__"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 1 paths, sha256=b9507c13bb8e18ce)."
    source := "Lib/multiprocessing/managers.py:NamespaceProxy.__getattr__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_NamespaceProxy___getattr___wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-NamespaceProxy---setattr--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["NamespaceProxy.__setattr__"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 1 paths, sha256=27041d1bddee0263)."
    source := "Lib/multiprocessing/managers.py:NamespaceProxy.__setattr__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_NamespaceProxy___setattr___wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-NamespaceProxy---delattr--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["NamespaceProxy.__delattr__"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 1 paths, sha256=0db61cb909da416a)."
    source := "Lib/multiprocessing/managers.py:NamespaceProxy.__delattr__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_NamespaceProxy___delattr___wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-ValueProxy-get"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["ValueProxy.get"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=85aef58d04b46014)."
    source := "Lib/multiprocessing/managers.py:ValueProxy.get"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_ValueProxy_get_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_ValueProxy_get_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-ValueProxy-set"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["ValueProxy.set"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=9c93a7206aa93342)."
    source := "Lib/multiprocessing/managers.py:ValueProxy.set"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_ValueProxy_set_spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_ValueProxy_set_wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-ListProxy---iadd--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["ListProxy.__iadd__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=69c59b50c7acafb5)."
    source := "Lib/multiprocessing/managers.py:ListProxy.__iadd__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_ListProxy___iadd___wp },
  { id := "bytecode-wp-w11p-Lib-multiprocessing-managers-py-ListProxy---imul--"
    pyFile := "Lib/multiprocessing/managers.py"
    pyFns := ["ListProxy.__imul__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=69c59b50c7acafb5)."
    source := "Lib/multiprocessing/managers.py:ListProxy.__imul__"
    status := .proven
    prop := ``w11p_Lib_multiprocessing_managers_py_ListProxy___imul___spec
    thm := some ``w11p_Lib_multiprocessing_managers_py_ListProxy___imul___wp }
]

end PyLean.Bytecode.Wave11p
