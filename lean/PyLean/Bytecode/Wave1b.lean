import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 1 (Wave1b): 19 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave1b

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

def w1b_Lib_posixpath_py_splitdrive_code (k_1 : Val) : Code :=
{
  name := "splitdrive"
  qualname := "splitdrive"
  flags := 67108867
  argcount := 1
  posonlyargcount := 1
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Split a pathname into drive and path. On Posix, drive is always\nempty.", k_1]
  names := #["os", "fspath"]
  localsplusnames := #["p"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_posixpath_py_splitdrive_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_posixpath_py_splitdrive_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 : Rt) (k_1 g1 a4 arg0 call5 res7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_posixpath_py_splitdrive_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "fspath" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (call5) (k_1) (rt6) = .ok res7 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.ref (rt8).heap.size) { { rt8 with heap := (rt8).heap.push (.tuple [res7, call5].toArray) } with pyRecursionRemaining := ({ rt8 with heap := (rt8).heap.push (.tuple [res7, call5].toArray) }).pyRecursionRemaining + 1 })

theorem w1b_Lib_posixpath_py_splitdrive_wp : w1b_Lib_posixpath_py_splitdrive_spec := by
  unfold w1b_Lib_posixpath_py_splitdrive_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_ntpath_py_basename_code : Code :=
{
  name := "basename"
  qualname := "basename"
  flags := 67108867
  argcount := 1
  posonlyargcount := 1
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Returns the final component of a pathname"]
  names := #["split"]
  localsplusnames := #["p"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_ntpath_py_basename_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_ntpath_py_basename_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "split" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 call3 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_ntpath_py_basename_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "split" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (Val.int 1) (rt4) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1b_Lib_ntpath_py_basename_wp : w1b_Lib_ntpath_py_basename_spec := by
  unfold w1b_Lib_ntpath_py_basename_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_ntpath_py_dirname_code : Code :=
{
  name := "dirname"
  qualname := "dirname"
  flags := 67108867
  argcount := 1
  posonlyargcount := 1
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Returns the directory component of a pathname"]
  names := #["split"]
  localsplusnames := #["p"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_ntpath_py_dirname_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_ntpath_py_dirname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "split" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 call3 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_ntpath_py_dirname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "split" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (Val.int 0) (rt4) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1b_Lib_ntpath_py_dirname_wp : w1b_Lib_ntpath_py_dirname_spec := by
  unfold w1b_Lib_ntpath_py_dirname_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_ntpath_py_isdevdrive_code : Code :=
{
  name := "isdevdrive"
  qualname := "isdevdrive"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Determines whether the specified path is on a Windows Dev Drive.\nDev Drives are not supported on the current platform"]
  names := #["os", "fspath"]
  localsplusnames := #["path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_ntpath_py_isdevdrive_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_ntpath_py_isdevdrive_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_ntpath_py_isdevdrive_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "fspath" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.bool false) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1b_Lib_ntpath_py_isdevdrive_wp : w1b_Lib_ntpath_py_isdevdrive_spec := by
  unfold w1b_Lib_ntpath_py_isdevdrive_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_genericpath_py_isjunction_code : Code :=
{
  name := "isjunction"
  qualname := "isjunction"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Test whether a path is a junction\nJunctions are not supported on the current platform"]
  names := #["os", "fspath"]
  localsplusnames := #["path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_genericpath_py_isjunction_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_genericpath_py_isjunction_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_genericpath_py_isjunction_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "fspath" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.bool false) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1b_Lib_genericpath_py_isjunction_wp : w1b_Lib_genericpath_py_isjunction_spec := by
  unfold w1b_Lib_genericpath_py_isjunction_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_genericpath_py_isdevdrive_code : Code :=
{
  name := "isdevdrive"
  qualname := "isdevdrive"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Determines whether the specified path is on a Windows Dev Drive.\nDev Drives are not supported on the current platform"]
  names := #["os", "fspath"]
  localsplusnames := #["path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_genericpath_py_isdevdrive_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_genericpath_py_isdevdrive_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_genericpath_py_isdevdrive_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "fspath" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.bool false) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1b_Lib_genericpath_py_isdevdrive_wp : w1b_Lib_genericpath_py_isdevdrive_spec := by
  unfold w1b_Lib_genericpath_py_isdevdrive_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_genericpath_py_samestat_code : Code :=
{
  name := "samestat"
  qualname := "samestat"
  flags := 67108867
  argcount := 2
  posonlyargcount := 2
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Test whether two stat buffers reference the same file"]
  names := #["st_ino", "st_dev"]
  localsplusnames := #["s1", "s2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_genericpath_py_samestat_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_genericpath_py_samestat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "st_ino" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 : Rt) (arg0 a2 arg1 a4 cmp5 a10 a12 cmp13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_genericpath_py_samestat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "st_ino" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "st_ino" (rt1) = .ok a4 rt3) →
    (∀ ctx, evalCompareOp om ctx 72 (a2) (a4) (rt3) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "st_dev" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg1) "st_dev" (rt9) = .ok a12 rt11) →
    (∀ ctx, evalCompareOp om ctx 72 (a10) (a12) (rt11) = .ok cmp13 rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (cmp13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 : Rt) (arg0 a2 arg1 a4 cmp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_genericpath_py_samestat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "st_ino" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "st_ino" (rt1) = .ok a4 rt3) →
    (∀ ctx, evalCompareOp om ctx 72 (a2) (a4) (rt3) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (cmp5) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w1b_Lib_genericpath_py_samestat_wp : w1b_Lib_genericpath_py_samestat_spec := by
  unfold w1b_Lib_genericpath_py_samestat_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_urllib_parse_py_unquote_plus_code : Code :=
{
  name := "unquote_plus"
  qualname := "unquote_plus"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Like unquote(), but also replace plus signs by spaces, as required for\nunquoting HTML form values.\n\nunquote_plus('%7e/abc+def') -> '~/abc def'\n", .str "+", .str " "]
  names := #["replace", "unquote"]
  localsplusnames := #["string", "encoding", "errors"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_urllib_parse_py_unquote_plus_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_parse_py_unquote_plus_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 : Rt) (arg0 m2 self3 call4 g6 arg1 arg2 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_parse_py_unquote_plus_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "+", .str " "]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "unquote" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (g6) (rt7) = .ok none (rt7)) →
    (isFunction (g6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call4, arg1, arg2]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w1b_Lib_urllib_parse_py_unquote_plus_wp : w1b_Lib_urllib_parse_py_unquote_plus_spec := by
  unfold w1b_Lib_urllib_parse_py_unquote_plus_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_urllib_error_py_URLError___str___code : Code :=
{
  name := "__str__"
  qualname := "URLError.__str__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "<urlopen error %s>"]
  names := #["reason"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_urllib_error_py_URLError___str___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_error_py_URLError___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "reason" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 res3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_error_py_URLError___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "reason" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 6 (.str "<urlopen error %s>") (a2) (rt1) = .ok res3 rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (res3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w1b_Lib_urllib_error_py_URLError___str___wp : w1b_Lib_urllib_error_py_URLError___str___spec := by
  unfold w1b_Lib_urllib_error_py_URLError___str___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_urllib_error_py_HTTPError___str___code : Code :=
{
  name := "__str__"
  qualname := "HTTPError.__str__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "HTTP Error ", .str ": "]
  names := #["code", "msg"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_urllib_error_py_HTTPError___str___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_error_py_HTTPError___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "code" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 : Val) (cv3 cv7 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_error_py_HTTPError___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "code" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.str ctx (a2) (rt1) = .ok (.str cv3) rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "msg" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.str ctx (a6) (rt5) = .ok (.str cv7) rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.str (String.join (([Val.str "HTTP Error ", Val.str cv3, Val.str ": ", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w1b_Lib_urllib_error_py_HTTPError___str___wp : w1b_Lib_urllib_error_py_HTTPError___str___spec := by
  unfold w1b_Lib_urllib_error_py_HTTPError___str___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_urllib_error_py_HTTPError___repr___code : Code :=
{
  name := "__repr__"
  qualname := "HTTPError.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "<HTTPError ", .str ": ", .str ">"]
  names := #["code", "msg"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_urllib_error_py_HTTPError___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_error_py_HTTPError___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "code" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 : Val) (cv3 cv7 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_urllib_error_py_HTTPError___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "code" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.str ctx (a2) (rt1) = .ok (.str cv3) rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "msg" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.repr ctx (a6) (rt5) = .ok (.str cv7) rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.str (String.join (([Val.str "<HTTPError ", Val.str cv3, Val.str ": ", Val.str cv7, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w1b_Lib_urllib_error_py_HTTPError___repr___wp : w1b_Lib_urllib_error_py_HTTPError___repr___spec := by
  unfold w1b_Lib_urllib_error_py_HTTPError___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_calendar_py_TextCalendar_formatday_code : Code :=
{
  name := "formatday"
  qualname := "TextCalendar.formatday"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nReturns a formatted day.\n", .str "%2i"]
  names := #["center"]
  localsplusnames := #["self", "day", "weekday", "width", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_TextCalendar_formatday_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_TextCalendar_formatday_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, evalCompareOp om ctx 88 (arg1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w1b_Lib_calendar_py_TextCalendar_formatday_wp : w1b_Lib_calendar_py_TextCalendar_formatday_spec := by
  unfold w1b_Lib_calendar_py_TextCalendar_formatday_spec
  intros
  bytecode_wp


def w1b_Lib_calendar_py_TextCalendar_formatweekday_code : Code :=
{
  name := "formatweekday"
  qualname := "TextCalendar.formatweekday"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nReturns a formatted week day name.\n"]
  names := #["max", "map", "len", "day_name", "day_abbr", "center"]
  localsplusnames := #["self", "day", "width", "names"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 6 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_TextCalendar_formatweekday_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_TextCalendar_formatweekday_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "max" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w1b_Lib_calendar_py_TextCalendar_formatweekday_wp : w1b_Lib_calendar_py_TextCalendar_formatweekday_spec := by
  unfold w1b_Lib_calendar_py_TextCalendar_formatweekday_spec
  intros
  bytecode_wp


def w1b_Lib_calendar_py_TextCalendar_formatmonthname_code : Code :=
{
  name := "formatmonthname"
  qualname := "TextCalendar.formatmonthname"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nReturn a formatted month name.\n", .str " "]
  names := #["_validate_month", "standalone_month_name", "center"]
  localsplusnames := #["self", "theyear", "themonth", "width", "withyear", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_TextCalendar_formatmonthname_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_TextCalendar_formatmonthname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_month" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 : Rt) (g1 arg2 call3 g5 res7 arg4 arg1 m16 self17 arg3 call18 : Val) (cv11 cv13 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_TextCalendar_formatmonthname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_month" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "standalone_month_name" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.binaryOp ctx 26 (g5) (arg2) (rt6) = .ok res7 rt8) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg4) (rt8) = .ok true rt10) →
    (∀ ctx, om.str ctx (res7) (rt10) = .ok (.str cv11) rt12) →
    (∀ ctx, om.repr ctx (arg1) (rt12) = .ok (.str cv13) rt14) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.str (String.join (([Val.str cv11, Val.str " ", Val.str cv13] : List Val).map fun | Val.str sv => sv | _ => ""))) "center" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg3]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 : Rt) (g1 arg2 call3 g5 res7 arg4 m12 self13 arg3 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_TextCalendar_formatmonthname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_month" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "standalone_month_name" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.binaryOp ctx 26 (g5) (arg2) (rt6) = .ok res7 rt8) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg4) (rt8) = .ok false rt10) →
    (∀ ctx, om.getMethod ctx (res7) "center" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg3]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w1b_Lib_calendar_py_TextCalendar_formatmonthname_wp : w1b_Lib_calendar_py_TextCalendar_formatmonthname_spec := by
  unfold w1b_Lib_calendar_py_TextCalendar_formatmonthname_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_calendar_py_HTMLCalendar_formatday_code : Code :=
{
  name := "formatday"
  qualname := "HTMLCalendar.formatday"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nReturn a day as a table cell.\n", .str "<td class=\"", .str "\">&nbsp;</td>", .str "\">", .str "</td>"]
  names := #["cssclass_noday", "cssclasses"]
  localsplusnames := #["self", "day", "weekday"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_HTMLCalendar_formatday_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatday_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, evalCompareOp om ctx 88 (arg1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w1b_Lib_calendar_py_HTMLCalendar_formatday_wp : w1b_Lib_calendar_py_HTMLCalendar_formatday_spec := by
  unfold w1b_Lib_calendar_py_HTMLCalendar_formatday_spec
  intros
  bytecode_wp


def w1b_Lib_calendar_py_HTMLCalendar_formatweekday_code : Code :=
{
  name := "formatweekday"
  qualname := "HTMLCalendar.formatweekday"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nReturn a weekday name as a table header.\n", .str "<th class=\"", .str "\">", .str "</th>"]
  names := #["cssclasses_weekday_head", "day_abbr"]
  localsplusnames := #["self", "day"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_HTMLCalendar_formatweekday_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatweekday_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cssclasses_weekday_head" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 rt12 : Rt) (arg0 a2 arg1 res3 fmt5 g7 res9 fmt11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatweekday_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "cssclasses_weekday_head" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (arg1) (rt1) = .ok res3 rt4) →
    (∀ sv, (res3) ≠ .str sv) →
    (∀ ctx, om.format ctx (res3) .null (rt4) = .ok fmt5 rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "day_abbr" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.binaryOp ctx 26 (g7) (arg1) (rt8) = .ok res9 rt10) →
    (∀ sv, (res9) ≠ .str sv) →
    (∀ ctx, om.format ctx (res9) .null (rt10) = .ok fmt11 rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str "<th class=\"", fmt5, Val.str "\">", fmt11, Val.str "</th>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w1b_Lib_calendar_py_HTMLCalendar_formatweekday_wp : w1b_Lib_calendar_py_HTMLCalendar_formatweekday_spec := by
  unfold w1b_Lib_calendar_py_HTMLCalendar_formatweekday_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_code : Code :=
{
  name := "formatmonthname"
  qualname := "HTMLCalendar.formatmonthname"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nReturn a month name as a table row.\n", .str " ", .str "<tr><th colspan=\"7\" class=\"", .str "\">", .str "</th></tr>"]
  names := #["_validate_month", "standalone_month_name", "cssclass_month_head"]
  localsplusnames := #["self", "theyear", "themonth", "withyear", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 13 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_month" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 : Rt) (g1 arg2 call3 arg3 g7 res9 fmt11 arg1 fmt13 arg0 a16 fmt17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_month" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "standalone_month_name" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.binaryOp ctx 26 (g7) (arg2) (rt8) = .ok res9 rt10) →
    (∀ sv, (res9) ≠ .str sv) →
    (∀ ctx, om.format ctx (res9) .null (rt10) = .ok fmt11 rt12) →
    (∀ sv, (arg1) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg1) .null (rt12) = .ok fmt13 rt14) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "cssclass_month_head" (rt14) = .ok a16 rt15) →
    (∀ sv, (a16) ≠ .str sv) →
    (∀ ctx, om.format ctx (a16) .null (rt15) = .ok fmt17 rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.str (String.join (([Val.str "<tr><th colspan=\"7\" class=\"", fmt17, Val.str "\">", Val.str (String.join (([fmt11, Val.str " ", fmt13] : List Val).map fun | Val.str sv => sv | _ => "")), Val.str "</th></tr>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 : Rt) (g1 arg2 call3 arg3 g7 res9 arg0 a12 fmt13 fmt15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_validate_month" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "standalone_month_name" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.binaryOp ctx 26 (g7) (arg2) (rt8) = .ok res9 rt10) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "cssclass_month_head" (rt10) = .ok a12 rt11) →
    (∀ sv, (a12) ≠ .str sv) →
    (∀ ctx, om.format ctx (a12) .null (rt11) = .ok fmt13 rt14) →
    (∀ sv, (res9) ≠ .str sv) →
    (∀ ctx, om.format ctx (res9) .null (rt14) = .ok fmt15 rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.str (String.join (([Val.str "<tr><th colspan=\"7\" class=\"", fmt13, Val.str "\">", fmt15, Val.str "</th></tr>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_wp : w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_spec := by
  unfold w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_code : Code :=
{
  name := "formatyearpage"
  qualname := "HTMLCalendar.formatyearpage"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "\nReturn a formatted year as a complete HTML page.\n"]
  names := #["formatyear", "_format_html_page"]
  localsplusnames := #["self", "theyear", "width", "css", "encoding", "content"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 21 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "formatyear" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (arg0 m2 self3 arg1 arg2 call4 m7 self8 arg3 arg4 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "formatyear" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_format_html_page" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, call4, arg3, arg4]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_wp : w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_spec := by
  unfold w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_code : Code :=
{
  name := "formatmonthpage"
  qualname := "HTMLCalendar.formatmonthpage"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 2
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "\nReturn a formatted month as a complete HTML page.\n"]
  names := #["formatmonth", "_format_html_page"]
  localsplusnames := #["self", "theyear", "themonth", "css", "encoding", "content"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 21 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "formatmonth" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (arg0 m2 self3 arg1 arg2 call4 m7 self8 arg3 arg4 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "formatmonth" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_format_html_page" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, call4, arg3, arg4]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_wp : w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_spec := by
  unfold w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w1b-Lib-posixpath-py-splitdrive"
    pyFile := "Lib/posixpath.py"
    pyFns := ["splitdrive"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=fdb44cd1e3c2fa9e)."
    source := "Lib/posixpath.py:splitdrive"
    status := .proven
    prop := ``w1b_Lib_posixpath_py_splitdrive_spec
    thm := some ``w1b_Lib_posixpath_py_splitdrive_wp },
  { id := "bytecode-wp-w1b-Lib-ntpath-py-basename"
    pyFile := "Lib/ntpath.py"
    pyFns := ["basename"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=578078337e8f5e1b)."
    source := "Lib/ntpath.py:basename"
    status := .proven
    prop := ``w1b_Lib_ntpath_py_basename_spec
    thm := some ``w1b_Lib_ntpath_py_basename_wp },
  { id := "bytecode-wp-w1b-Lib-ntpath-py-dirname"
    pyFile := "Lib/ntpath.py"
    pyFns := ["dirname"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=d78ec76234b563c9)."
    source := "Lib/ntpath.py:dirname"
    status := .proven
    prop := ``w1b_Lib_ntpath_py_dirname_spec
    thm := some ``w1b_Lib_ntpath_py_dirname_wp },
  { id := "bytecode-wp-w1b-Lib-ntpath-py-isdevdrive"
    pyFile := "Lib/ntpath.py"
    pyFns := ["isdevdrive"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=13911576f7e71e2a)."
    source := "Lib/ntpath.py:isdevdrive"
    status := .proven
    prop := ``w1b_Lib_ntpath_py_isdevdrive_spec
    thm := some ``w1b_Lib_ntpath_py_isdevdrive_wp },
  { id := "bytecode-wp-w1b-Lib-genericpath-py-isjunction"
    pyFile := "Lib/genericpath.py"
    pyFns := ["isjunction"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=13911576f7e71e2a)."
    source := "Lib/genericpath.py:isjunction"
    status := .proven
    prop := ``w1b_Lib_genericpath_py_isjunction_spec
    thm := some ``w1b_Lib_genericpath_py_isjunction_wp },
  { id := "bytecode-wp-w1b-Lib-genericpath-py-isdevdrive"
    pyFile := "Lib/genericpath.py"
    pyFns := ["isdevdrive"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=13911576f7e71e2a)."
    source := "Lib/genericpath.py:isdevdrive"
    status := .proven
    prop := ``w1b_Lib_genericpath_py_isdevdrive_spec
    thm := some ``w1b_Lib_genericpath_py_isdevdrive_wp },
  { id := "bytecode-wp-w1b-Lib-genericpath-py-samestat"
    pyFile := "Lib/genericpath.py"
    pyFns := ["samestat"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=2e62c873c8935bbf)."
    source := "Lib/genericpath.py:samestat"
    status := .proven
    prop := ``w1b_Lib_genericpath_py_samestat_spec
    thm := some ``w1b_Lib_genericpath_py_samestat_wp },
  { id := "bytecode-wp-w1b-Lib-urllib-parse-py-unquote-plus"
    pyFile := "Lib/urllib/parse.py"
    pyFns := ["unquote_plus"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 2 paths, sha256=e3a93db32400bd14)."
    source := "Lib/urllib/parse.py:unquote_plus"
    status := .proven
    prop := ``w1b_Lib_urllib_parse_py_unquote_plus_spec
    thm := some ``w1b_Lib_urllib_parse_py_unquote_plus_wp },
  { id := "bytecode-wp-w1b-Lib-urllib-error-py-URLError---str--"
    pyFile := "Lib/urllib/error.py"
    pyFns := ["URLError.__str__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7c751d1a4bccbbb9)."
    source := "Lib/urllib/error.py:URLError.__str__"
    status := .proven
    prop := ``w1b_Lib_urllib_error_py_URLError___str___spec
    thm := some ``w1b_Lib_urllib_error_py_URLError___str___wp },
  { id := "bytecode-wp-w1b-Lib-urllib-error-py-HTTPError---str--"
    pyFile := "Lib/urllib/error.py"
    pyFns := ["HTTPError.__str__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=0575d575993a897f)."
    source := "Lib/urllib/error.py:HTTPError.__str__"
    status := .proven
    prop := ``w1b_Lib_urllib_error_py_HTTPError___str___spec
    thm := some ``w1b_Lib_urllib_error_py_HTTPError___str___wp },
  { id := "bytecode-wp-w1b-Lib-urllib-error-py-HTTPError---repr--"
    pyFile := "Lib/urllib/error.py"
    pyFns := ["HTTPError.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=f941219765f6bb85)."
    source := "Lib/urllib/error.py:HTTPError.__repr__"
    status := .proven
    prop := ``w1b_Lib_urllib_error_py_HTTPError___repr___spec
    thm := some ``w1b_Lib_urllib_error_py_HTTPError___repr___wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-TextCalendar-formatday"
    pyFile := "Lib/calendar.py"
    pyFns := ["TextCalendar.formatday"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 1 paths, sha256=6134df571323991a)."
    source := "Lib/calendar.py:TextCalendar.formatday"
    status := .proven
    prop := ``w1b_Lib_calendar_py_TextCalendar_formatday_spec
    thm := some ``w1b_Lib_calendar_py_TextCalendar_formatday_wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-TextCalendar-formatweekday"
    pyFile := "Lib/calendar.py"
    pyFns := ["TextCalendar.formatweekday"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 1 paths, sha256=183a799ed9c18cdc)."
    source := "Lib/calendar.py:TextCalendar.formatweekday"
    status := .proven
    prop := ``w1b_Lib_calendar_py_TextCalendar_formatweekday_spec
    thm := some ``w1b_Lib_calendar_py_TextCalendar_formatweekday_wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-TextCalendar-formatmonthname"
    pyFile := "Lib/calendar.py"
    pyFns := ["TextCalendar.formatmonthname"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=6e56e345a9661e91)."
    source := "Lib/calendar.py:TextCalendar.formatmonthname"
    status := .proven
    prop := ``w1b_Lib_calendar_py_TextCalendar_formatmonthname_spec
    thm := some ``w1b_Lib_calendar_py_TextCalendar_formatmonthname_wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-HTMLCalendar-formatday"
    pyFile := "Lib/calendar.py"
    pyFns := ["HTMLCalendar.formatday"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 1 paths, sha256=9f97c873f474104d)."
    source := "Lib/calendar.py:HTMLCalendar.formatday"
    status := .proven
    prop := ``w1b_Lib_calendar_py_HTMLCalendar_formatday_spec
    thm := some ``w1b_Lib_calendar_py_HTMLCalendar_formatday_wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-HTMLCalendar-formatweekday"
    pyFile := "Lib/calendar.py"
    pyFns := ["HTMLCalendar.formatweekday"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=34a8a85ab811a1f5)."
    source := "Lib/calendar.py:HTMLCalendar.formatweekday"
    status := .proven
    prop := ``w1b_Lib_calendar_py_HTMLCalendar_formatweekday_spec
    thm := some ``w1b_Lib_calendar_py_HTMLCalendar_formatweekday_wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-HTMLCalendar-formatmonthname"
    pyFile := "Lib/calendar.py"
    pyFns := ["HTMLCalendar.formatmonthname"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 3 paths, sha256=4ceaefec95b1d918)."
    source := "Lib/calendar.py:HTMLCalendar.formatmonthname"
    status := .proven
    prop := ``w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_spec
    thm := some ``w1b_Lib_calendar_py_HTMLCalendar_formatmonthname_wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-HTMLCalendar-formatyearpage"
    pyFile := "Lib/calendar.py"
    pyFns := ["HTMLCalendar.formatyearpage"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=aec2e34dc7aaea1d)."
    source := "Lib/calendar.py:HTMLCalendar.formatyearpage"
    status := .proven
    prop := ``w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_spec
    thm := some ``w1b_Lib_calendar_py_HTMLCalendar_formatyearpage_wp },
  { id := "bytecode-wp-w1b-Lib-calendar-py-HTMLCalendar-formatmonthpage"
    pyFile := "Lib/calendar.py"
    pyFns := ["HTMLCalendar.formatmonthpage"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=aec2e34dc7aaea1d)."
    source := "Lib/calendar.py:HTMLCalendar.formatmonthpage"
    status := .proven
    prop := ``w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_spec
    thm := some ``w1b_Lib_calendar_py_HTMLCalendar_formatmonthpage_wp }
]

end PyLean.Bytecode.Wave1b
