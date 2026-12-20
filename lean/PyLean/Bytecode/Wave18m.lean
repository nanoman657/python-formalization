import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 18 (Wave18m): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave18m

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w18m_Lib_os_py__Environ___len___code : Code :=
{
  name := "__len__"
  qualname := "_Environ.__len__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["len", "_data"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py__Environ___len___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py__Environ___len___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py__Environ___len___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_data" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py__Environ___len___wp : w18m_Lib_os_py__Environ___len___spec := by
  unfold w18m_Lib_os_py__Environ___len___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py__Environ_copy_code : Code :=
{
  name := "copy"
  qualname := "_Environ.copy"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["dict"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py__Environ_copy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py__Environ_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 arg0 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py__Environ_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dict" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py__Environ_copy_wp : w18m_Lib_os_py__Environ_copy_spec := by
  unfold w18m_Lib_os_py__Environ_copy_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_getenv_code : Code :=
{
  name := "getenv"
  qualname := "getenv"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Get an environment variable, return None if it doesn't exist.\nThe optional second argument can specify an alternate default.\nkey, default and the result are str."]
  names := #["environ", "get"]
  localsplusnames := #["key", "default"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_getenv_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_getenv_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "environ" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (g1 m4 self5 arg0 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_getenv_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "environ" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "get" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_getenv_wp : w18m_Lib_os_py_getenv_spec := by
  unfold w18m_Lib_os_py_getenv_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_getenvb_code : Code :=
{
  name := "getenvb"
  qualname := "getenvb"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Get an environment variable, return None if it doesn't exist.\nThe optional second argument can specify an alternate default.\nkey, default and the result are bytes."]
  names := #["environb", "get"]
  localsplusnames := #["key", "default"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_getenvb_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_getenvb_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "environb" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (g1 m4 self5 arg0 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_getenvb_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "environb" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "get" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_getenvb_wp : w18m_Lib_os_py_getenvb_spec := by
  unfold w18m_Lib_os_py_getenvb_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_spawnv_code : Code :=
{
  name := "spawnv"
  qualname := "spawnv"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "spawnv(mode, file, args) -> integer\n\nExecute file with arguments from args in a subprocess.\nIf mode == P_NOWAIT return the pid of the process.\nIf mode == P_WAIT return the process's exit code if it exits normally;\notherwise return -SIG, where SIG is the signal that killed it. "]
  names := #["_spawnvef", "execv"]
  localsplusnames := #["mode", "file", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_spawnv_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnv_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 arg1 arg2 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnv_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "execv" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2, .none, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_spawnv_wp : w18m_Lib_os_py_spawnv_spec := by
  unfold w18m_Lib_os_py_spawnv_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_spawnve_code : Code :=
{
  name := "spawnve"
  qualname := "spawnve"
  flags := 67108867
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "spawnve(mode, file, args, env) -> integer\n\nExecute file with arguments from args in a subprocess with the\nspecified environment.\nIf mode == P_NOWAIT return the pid of the process.\nIf mode == P_WAIT return the process's exit code if it exits normally;\notherwise return -SIG, where SIG is the signal that killed it. "]
  names := #["_spawnvef", "execve"]
  localsplusnames := #["mode", "file", "args", "env"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_spawnve_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnve_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 arg1 arg2 arg3 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnve_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "execve" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2, arg3, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_spawnve_wp : w18m_Lib_os_py_spawnve_spec := by
  unfold w18m_Lib_os_py_spawnve_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_spawnvp_code : Code :=
{
  name := "spawnvp"
  qualname := "spawnvp"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "spawnvp(mode, file, args) -> integer\n\nExecute file (which is looked for along $PATH) with arguments from\nargs in a subprocess.\nIf mode == P_NOWAIT return the pid of the process.\nIf mode == P_WAIT return the process's exit code if it exits normally;\notherwise return -SIG, where SIG is the signal that killed it. "]
  names := #["_spawnvef", "execvp"]
  localsplusnames := #["mode", "file", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_spawnvp_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnvp_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 arg1 arg2 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnvp_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "execvp" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2, .none, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_spawnvp_wp : w18m_Lib_os_py_spawnvp_spec := by
  unfold w18m_Lib_os_py_spawnvp_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_spawnvpe_code : Code :=
{
  name := "spawnvpe"
  qualname := "spawnvpe"
  flags := 67108867
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "spawnvpe(mode, file, args, env) -> integer\n\nExecute file (which is looked for along $PATH) with arguments from\nargs in a subprocess with the supplied environment.\nIf mode == P_NOWAIT return the pid of the process.\nIf mode == P_WAIT return the process's exit code if it exits normally;\notherwise return -SIG, where SIG is the signal that killed it. "]
  names := #["_spawnvef", "execvpe"]
  localsplusnames := #["mode", "file", "args", "env"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_spawnvpe_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnvpe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 arg1 arg2 arg3 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnvpe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_spawnvef" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "execvpe" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2, arg3, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_spawnvpe_wp : w18m_Lib_os_py_spawnvpe_spec := by
  unfold w18m_Lib_os_py_spawnvpe_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_spawnl_code : Code :=
{
  name := "spawnl"
  qualname := "spawnl"
  flags := 67108871
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "spawnl(mode, file, *args) -> integer\n\nExecute file with arguments from args in a subprocess.\nIf mode == P_NOWAIT return the pid of the process.\nIf mode == P_WAIT return the process's exit code if it exits normally;\notherwise return -SIG, where SIG is the signal that killed it. "]
  names := #["spawnv"]
  localsplusnames := #["mode", "file", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_spawnl_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "spawnv" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 arg0 arg1 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "spawnv" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_spawnl_wp : w18m_Lib_os_py_spawnl_spec := by
  unfold w18m_Lib_os_py_spawnl_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_os_py_spawnlp_code : Code :=
{
  name := "spawnlp"
  qualname := "spawnlp"
  flags := 67108871
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "spawnlp(mode, file, *args) -> integer\n\nExecute file (which is looked for along $PATH) with arguments from\nargs in a subprocess with the supplied environment.\nIf mode == P_NOWAIT return the pid of the process.\nIf mode == P_WAIT return the process's exit code if it exits normally;\notherwise return -SIG, where SIG is the signal that killed it. "]
  names := #["spawnvp"]
  localsplusnames := #["mode", "file", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_os_py_spawnlp_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnlp_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "spawnvp" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 arg0 arg1 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_os_py_spawnlp_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "spawnvp" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18m_Lib_os_py_spawnlp_wp : w18m_Lib_os_py_spawnlp_spec := by
  unfold w18m_Lib_os_py_spawnlp_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pdb_py__ScriptTarget__safe_realpath_code : Code :=
{
  name := "_safe_realpath"
  qualname := "_ScriptTarget._safe_realpath"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nReturn the canonical path (realpath) if it is accessible from the userspace.\nOtherwise (for example, if the path is a symlink to an anonymous pipe),\nreturn the original path.\n\nSee GH-142315.\n"]
  names := #["os", "path", "realpath", "exists"]
  localsplusnames := #["path", "realpath"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pdb_py__ScriptTarget__safe_realpath_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py__ScriptTarget__safe_realpath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 : Rt) (g1 a4 m6 self7 arg0 call8 g10 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py__ScriptTarget__safe_realpath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "realpath" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "exists" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call8]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call8) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 : Rt) (g1 a4 m6 self7 arg0 call8 g10 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py__ScriptTarget__safe_realpath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "realpath" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "exists" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call8]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (arg0) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w18m_Lib_pdb_py__ScriptTarget__safe_realpath_wp : w18m_Lib_pdb_py__ScriptTarget__safe_realpath_spec := by
  unfold w18m_Lib_pdb_py__ScriptTarget__safe_realpath_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pdb_py_Pdb_reset_code : Code :=
{
  name := "reset"
  qualname := "Pdb.reset"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["bdb", "Bdb", "reset", "forget"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pdb_py_Pdb_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_Pdb_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "bdb" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt14 : Rt) (g1 a4 m6 self7 arg0 call8 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_Pdb_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "bdb" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "Bdb" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "reset" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "forget" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18m_Lib_pdb_py_Pdb_reset_wp : w18m_Lib_pdb_py_Pdb_reset_spec := by
  unfold w18m_Lib_pdb_py_Pdb_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pdb_py_run_code : Code :=
{
  name := "run"
  qualname := "run"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Execute the *statement* (given as a string or a code object)\nunder debugger control.\n\nThe debugger prompt appears before any code is executed; you can set\nbreakpoints and type continue, or you can step through the statement\nusing step or next.\n\nThe optional *globals* and *locals* arguments specify the\nenvironment in which the code is executed; by default the\ndictionary of the module __main__ is used (see the explanation of\nthe built-in exec() or eval() functions.).\n"]
  names := #["Pdb", "run"]
  localsplusnames := #["statement", "globals", "locals"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pdb_py_run_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Pdb" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 : Rt) (g1 call3 m6 self7 arg0 arg1 arg2 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Pdb" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call3) "run" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0, arg1, arg2]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18m_Lib_pdb_py_run_wp : w18m_Lib_pdb_py_run_spec := by
  unfold w18m_Lib_pdb_py_run_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pdb_py_runeval_code : Code :=
{
  name := "runeval"
  qualname := "runeval"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Evaluate the *expression* (given as a string or a code object)\nunder debugger control.\n\nWhen runeval() returns, it returns the value of the expression.\nOtherwise this function is similar to run().\n"]
  names := #["Pdb", "runeval"]
  localsplusnames := #["expression", "globals", "locals"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pdb_py_runeval_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_runeval_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Pdb" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 : Rt) (g1 call3 m6 self7 arg0 arg1 arg2 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_runeval_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Pdb" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call3) "runeval" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0, arg1, arg2]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18m_Lib_pdb_py_runeval_wp : w18m_Lib_pdb_py_runeval_spec := by
  unfold w18m_Lib_pdb_py_runeval_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pdb_py_runctx_code : Code :=
{
  name := "runctx"
  qualname := "runctx"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["run"]
  localsplusnames := #["statement", "globals", "locals"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pdb_py_runctx_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_runctx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "run" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 arg0 arg1 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_runctx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "run" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18m_Lib_pdb_py_runctx_wp : w18m_Lib_pdb_py_runctx_spec := by
  unfold w18m_Lib_pdb_py_runctx_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pdb_py_post_mortem_code : Code :=
{
  name := "post_mortem"
  qualname := "post_mortem"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Enter post-mortem debugging of the given *traceback*, or *exception*\nobject.\n\nIf no traceback is given, it uses the one of the exception that is\ncurrently being handled (an exception must be being handled if the\ndefault is to be used).\n\nIf `t` is an exception object, the `exceptions` command makes it possible to\nlist and inspect its chained exceptions (if any).\n"]
  names := #["_post_mortem", "Pdb"]
  localsplusnames := #["t"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pdb_py_post_mortem_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_post_mortem_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_post_mortem" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 g3 call5 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_post_mortem_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_post_mortem" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Pdb" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) []) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, call5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18m_Lib_pdb_py_post_mortem_wp : w18m_Lib_pdb_py_post_mortem_spec := by
  unfold w18m_Lib_pdb_py_post_mortem_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pdb_py_pm_code : Code :=
{
  name := "pm"
  qualname := "pm"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Enter post-mortem debugging of the traceback found in sys.last_exc."]
  names := #["post_mortem", "sys", "last_exc"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pdb_py_pm_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_pm_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "post_mortem" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 : Rt) (g1 g3 a6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pdb_py_pm_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "post_mortem" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "last_exc" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18m_Lib_pdb_py_pm_wp : w18m_Lib_pdb_py_pm_spec := by
  unfold w18m_Lib_pdb_py_pm_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pickle_py__Pickler_clear_memo_code : Code :=
{
  name := "clear_memo"
  qualname := "_Pickler.clear_memo"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Clears the pickler's \"memo\".\n\nThe memo is the data structure that remembers which objects the\npickler has already seen, so that shared or recursive objects\nare pickled by reference and not by value.  This method is\nuseful when re-using picklers.\n"]
  names := #["memo", "clear"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pickle_py__Pickler_clear_memo_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pickle_py__Pickler_clear_memo_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "memo" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pickle_py__Pickler_clear_memo_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "memo" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "clear" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18m_Lib_pickle_py__Pickler_clear_memo_wp : w18m_Lib_pickle_py__Pickler_clear_memo_spec := by
  unfold w18m_Lib_pickle_py__Pickler_clear_memo_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pickle_py__Unpickler_load_binpersid_code : Code :=
{
  name := "load_binpersid"
  qualname := "_Unpickler.load_binpersid"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["stack", "pop", "append", "persistent_load"]
  localsplusnames := #["self", "pid"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_pickle_py__Unpickler_load_binpersid_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pickle_py__Unpickler_load_binpersid_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stack" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt11 rt15 rt17 : Rt) (arg0 a2 m4 self5 call6 m9 self10 m12 self13 call14 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pickle_py__Unpickler_load_binpersid_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stack" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "pop" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "append" (rt7) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getMethod ctx (arg0) "persistent_load" (rt8) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call6]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (m9) (rt15) = .ok none (rt15)) →
    (isFunction (m9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w18m_Lib_pickle_py__Unpickler_load_binpersid_wp : w18m_Lib_pickle_py__Unpickler_load_binpersid_spec := by
  unfold w18m_Lib_pickle_py__Unpickler_load_binpersid_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_pkgutil_py_get_importer_code : Code :=
{
  name := "get_importer"
  qualname := "get_importer"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Retrieve a finder for the given path item\n\nThe returned finder is cached in sys.path_importer_cache\nif it was newly created by a path hook.\n\nThe cache (or part of it) can be cleared manually if a\nrescan of sys.path_hooks is necessary.\n"]
  names := #["os", "fsdecode", "sys", "path_importer_cache", "KeyError", "path_hooks", "setdefault", "ImportError"]
  localsplusnames := #["path_item", "importer", "path_hook"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 62 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 1 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[153, 23, 50, 0, 178, 31, 66, 24, 3, 193, 18, 39, 65, 62, 6, 193, 57, 2, 66, 24, 3, 193, 62, 11, 66, 13, 9, 194, 9, 3, 66, 24, 3, 194, 12, 1, 66, 13, 9, 194, 13, 7, 66, 24, 3, 194, 23, 1, 66, 24, 3]
}

def w18m_Lib_pkgutil_py_get_importer_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pkgutil_py_get_importer_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 : Rt) (g1 a4 arg0 call5 g7 a10 res11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_pkgutil_py_get_importer_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "fsdecode" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "sys" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "path_importer_cache" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.binaryOp ctx 26 (a10) (call5) (rt9) = .ok res11 rt12) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (res11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w18m_Lib_pkgutil_py_get_importer_wp : w18m_Lib_pkgutil_py_get_importer_spec := by
  unfold w18m_Lib_pkgutil_py_get_importer_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_platform_py__follow_symlinks_code : Code :=
{
  name := "_follow_symlinks"
  qualname := "_follow_symlinks"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "In case filepath is a symlink, follow it until a\nreal file is reached.\n"]
  names := #["os", "path", "abspath", "islink", "normpath", "join", "dirname", "readlink"]
  localsplusnames := #["filepath"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 113 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .JUMP_BACKWARD, arg := 149 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_platform_py__follow_symlinks_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py__follow_symlinks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 : Rt) (g1 a4 m6 self7 arg0 call8 g10 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py__follow_symlinks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "abspath" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "islink" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call8]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call8) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt20 rt22 rt23 rt25 rt29 rt30 rt32 rt36 rt37 rt39 rt43 rt45 rt46 rt49 rt51 rt53 rt55 rt56 rt58 rt62 rt64 : Rt) (g1 a4 m6 self7 arg0 call8 g10 a13 m15 self16 call17 g21 a24 m26 self27 g28 a31 m33 self34 g35 a38 m40 self41 call42 g44 a47 call48 call50 call52 g54 a57 m59 self60 call61 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py__follow_symlinks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "abspath" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "os" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "path" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "islink" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [call8]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "os" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "path" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "normpath" (rt23) = .ok (m26, self27) rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "os" r = .ok g28 { r with rt := rt29 }) →
    (∀ ctx, om.getAttr ctx (g28) "path" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "join" (rt30) = .ok (m33, self34) rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "os" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (g35) "path" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "dirname" (rt37) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [call8]) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "os" r = .ok g44 { r with rt := rt45 }) →
    (∀ ctx, om.getAttr ctx (g44) "readlink" (rt45) = .ok a47 rt46) →
    (methodParts (a47) (rt46) = .ok none (rt46)) →
    (isFunction (a47) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (a47) (withSelf (.null) [call8]) [] (rt46) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (methodParts (m33) (rt49) = .ok none (rt49)) →
    (isFunction (m33) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [call42, call48]) [] (rt49) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (methodParts (m26) (rt51) = .ok none (rt51)) →
    (isFunction (m26) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [call50]) [] (rt51) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (0 < f.fast.size) →
    ((rt53).pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt53 → loadGlobal e "os" r = .ok g54 { r with rt := rt55 }) →
    (∀ ctx, om.getAttr ctx (g54) "path" (rt55) = .ok a57 rt56) →
    (∀ ctx, om.getMethod ctx (a57) "islink" (rt56) = .ok (m59, self60) rt58) →
    (methodParts (m59) (rt58) = .ok none (rt58)) →
    (isFunction (m59) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m59) (withSelf (self60) [call52]) [] (rt58) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call61) (rt62) = .ok false rt64) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (call52) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 })

theorem w18m_Lib_platform_py__follow_symlinks_wp : w18m_Lib_platform_py__follow_symlinks_spec := by
  unfold w18m_Lib_platform_py__follow_symlinks_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_platform_py_uname_result___iter___code : Code :=
{
  name := "__iter__"
  qualname := "uname_result.__iter__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.none]
  names := #["itertools", "chain", "super", "__iter__", "processor"]
  localsplusnames := #["self", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_platform_py_uname_result___iter___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py_uname_result___iter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "itertools" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt20 : Rt) (cf2 g3 a6 g7 dv9 arg0 sup11 sa13 call15 a18 call19 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py_uname_result___iter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "itertools" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "chain" (rt4) = .ok a6 rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "super" r = .ok g7 { r with rt := rt8 }) →
    (cellGet (cf2) (rt8) = .ok dv9 rt10) →
    (dv9 ≠ .null) →
    (∀ ctx, om.call ctx (g7) (if (13 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else []) [] (rt10) = .ok sup11 rt12) →
    (∀ ctx, om.getAttr ctx (sup11) "__iter__" (rt12) = .ok sa13 rt14) →
    (methodParts (sa13) (rt14) = .ok none (rt14)) →
    (isFunction (sa13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (sa13) (withSelf (.null) []) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "processor" (rt16) = .ok a18 rt17) →
    (methodParts (a6) ({ rt17 with heap := (rt17).heap.push (.tuple ([a18] : List Val).toArray) }) = .ok none ({ rt17 with heap := (rt17).heap.push (.tuple ([a18] : List Val).toArray) })) →
    (isFunction (a6) ({ rt17 with heap := (rt17).heap.push (.tuple ([a18] : List Val).toArray) }) = .ok false ({ rt17 with heap := (rt17).heap.push (.tuple ([a18] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) [call15, .ref (rt17).heap.size]) [] ({ rt17 with heap := (rt17).heap.push (.tuple ([a18] : List Val).toArray) }) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w18m_Lib_platform_py_uname_result___iter___wp : w18m_Lib_platform_py_uname_result___iter___spec := by
  unfold w18m_Lib_platform_py_uname_result___iter___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_platform_py_uname_result___len___code : Code :=
{
  name := "__len__"
  qualname := "uname_result.__len__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none]
  names := #["len", "tuple", "iter"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_platform_py_uname_result___len___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py_uname_result___len___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 g3 g5 arg0 call7 call9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py_uname_result___len___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "iter" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (g3) (rt8) = .ok none (rt8)) →
    (isFunction (g3) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (methodParts (g1) (rt10) = .ok none (rt10)) →
    (isFunction (g1) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w18m_Lib_platform_py_uname_result___len___wp : w18m_Lib_platform_py_uname_result___len___spec := by
  unfold w18m_Lib_platform_py_uname_result___len___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_platform_py_invalidate_caches_code : Code :=
{
  name := "invalidate_caches"
  qualname := "invalidate_caches"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Invalidate the cached results."]
  names := #["_uname_cache", "_os_release_cache", "_sys_version_cache", "clear", "_platform_cache"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_GLOBAL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_GLOBAL, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_platform_py_invalidate_caches_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 : Rt) (ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py_invalidate_caches_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ((dictSetStr f.globals "_uname_cache" (.none) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ((dictSetStr f.globals "_os_release_cache" (.none) : RM Unit) (rt1) = .ok () rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_sys_version_cache" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 6 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt9 rt11 rt12 rt16 : Rt) (g3 m6 self7 call8 g10 m13 self14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_platform_py_invalidate_caches_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ((dictSetStr f.globals "_uname_cache" (.none) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ((dictSetStr f.globals "_os_release_cache" (.none) : RM Unit) (rt1) = .ok () rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_sys_version_cache" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "clear" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_platform_cache" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getMethod ctx (g10) "clear" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w18m_Lib_platform_py_invalidate_caches_wp : w18m_Lib_platform_py_invalidate_caches_spec := by
  unfold w18m_Lib_platform_py_invalidate_caches_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_plistlib_py_UID___reduce___code : Code :=
{
  name := "__reduce__"
  qualname := "UID.__reduce__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["__class__", "data"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_plistlib_py_UID___reduce___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_plistlib_py_UID___reduce___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 : Rt) (arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_plistlib_py_UID___reduce___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "data" (rt1) = .ok a4 rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.ref ({ rt3 with heap := (rt3).heap.push (.tuple ([a4] : List Val).toArray) }).heap.size) { { { rt3 with heap := (rt3).heap.push (.tuple ([a4] : List Val).toArray) } with heap := ({ rt3 with heap := (rt3).heap.push (.tuple ([a4] : List Val).toArray) }).heap.push (.tuple ([a2, .ref (rt3).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt3 with heap := (rt3).heap.push (.tuple ([a4] : List Val).toArray) } with heap := ({ rt3 with heap := (rt3).heap.push (.tuple ([a4] : List Val).toArray) }).heap.push (.tuple ([a2, .ref (rt3).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w18m_Lib_plistlib_py_UID___reduce___wp : w18m_Lib_plistlib_py_UID___reduce___spec := by
  unfold w18m_Lib_plistlib_py_UID___reduce___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_plistlib_py_UID___hash___code : Code :=
{
  name := "__hash__"
  qualname := "UID.__hash__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["hash", "data"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_plistlib_py_UID___hash___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_plistlib_py_UID___hash___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hash" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_plistlib_py_UID___hash___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hash" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "data" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18m_Lib_plistlib_py_UID___hash___wp : w18m_Lib_plistlib_py_UID___hash___spec := by
  unfold w18m_Lib_plistlib_py_UID___hash___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_poplib_py_POP3_set_debuglevel_code : Code :=
{
  name := "set_debuglevel"
  qualname := "POP3.set_debuglevel"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_debugging"]
  localsplusnames := #["self", "level"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_poplib_py_POP3_set_debuglevel_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_poplib_py_POP3_set_debuglevel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_debugging" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_poplib_py_POP3_set_debuglevel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_debugging" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18m_Lib_poplib_py_POP3_set_debuglevel_wp : w18m_Lib_poplib_py_POP3_set_debuglevel_spec := by
  unfold w18m_Lib_poplib_py_POP3_set_debuglevel_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_profile_py__Utils_runctx_code : Code :=
{
  name := "runctx"
  qualname := "_Utils.runctx"
  flags := 134217731
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none]
  names := #["profiler", "runctx", "SystemExit", "_show"]
  localsplusnames := #["self", "statement", "globals", "locals", "filename", "sort", "prof"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 100 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 33 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 100 }, { op := .LOAD_FAST, arg := 5 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[147, 18, 57, 0, 185, 11, 65, 7, 3, 193, 4, 2, 65, 10, 0, 193, 6, 1, 65, 7, 3, 193, 7, 3, 65, 10, 0, 193, 10, 20, 65, 30, 3]
}

def w18m_Lib_profile_py__Utils_runctx_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_profile_py__Utils_runctx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "profiler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt15 : Rt) (arg0 m2 self3 call4 m7 self8 arg1 arg2 arg3 call9 m12 self13 arg4 arg5 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_profile_py__Utils_runctx_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "profiler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call4) "runctx" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, arg2, arg3]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_show" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call4, arg4, arg5]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w18m_Lib_profile_py__Utils_runctx_wp : w18m_Lib_profile_py__Utils_runctx_spec := by
  unfold w18m_Lib_profile_py__Utils_runctx_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_profile_py_Profile_fake_code___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Profile.fake_code.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["repr", "co_filename", "co_line", "co_name"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_profile_py_Profile_fake_code___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_profile_py_Profile_fake_code___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "repr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt10 : Rt) (g1 arg0 a4 a6 a8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_profile_py_Profile_fake_code___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "repr" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "co_filename" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "co_line" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "co_name" (rt5) = .ok a8 rt7) →
    (methodParts (g1) ({ rt7 with heap := (rt7).heap.push (.tuple ([a4, a6, a8] : List Val).toArray) }) = .ok none ({ rt7 with heap := (rt7).heap.push (.tuple ([a4, a6, a8] : List Val).toArray) })) →
    (isFunction (g1) ({ rt7 with heap := (rt7).heap.push (.tuple ([a4, a6, a8] : List Val).toArray) }) = .ok false ({ rt7 with heap := (rt7).heap.push (.tuple ([a4, a6, a8] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.ref (rt7).heap.size]) [] ({ rt7 with heap := (rt7).heap.push (.tuple ([a4, a6, a8] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18m_Lib_profile_py_Profile_fake_code___repr___wp : w18m_Lib_profile_py_Profile_fake_code___repr___spec := by
  unfold w18m_Lib_profile_py_Profile_fake_code___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18m_Lib_profile_py_Profile_fake_frame___init___code : Code :=
{
  name := "__init__"
  qualname := "Profile.fake_frame.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["f_code", "f_back"]
  localsplusnames := #["self", "code", "prior"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18m_Lib_profile_py_Profile_fake_frame___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_profile_py_Profile_fake_frame___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "f_code" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18m_Lib_profile_py_Profile_fake_frame___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "f_code" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "f_back" (arg2) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w18m_Lib_profile_py_Profile_fake_frame___init___wp : w18m_Lib_profile_py_Profile_fake_frame___init___spec := by
  unfold w18m_Lib_profile_py_Profile_fake_frame___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w18m-Lib-os-py--Environ---len--"
    pyFile := "Lib/os.py"
    pyFns := ["_Environ.__len__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/os.py:_Environ.__len__"
    status := .proven
    prop := ``w18m_Lib_os_py__Environ___len___spec
    thm := some ``w18m_Lib_os_py__Environ___len___wp },
  { id := "bytecode-wp-w18m-Lib-os-py--Environ-copy"
    pyFile := "Lib/os.py"
    pyFns := ["_Environ.copy"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=92338b20554831fe)."
    source := "Lib/os.py:_Environ.copy"
    status := .proven
    prop := ``w18m_Lib_os_py__Environ_copy_spec
    thm := some ``w18m_Lib_os_py__Environ_copy_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-getenv"
    pyFile := "Lib/os.py"
    pyFns := ["getenv"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=ba817e674ae8d7ca)."
    source := "Lib/os.py:getenv"
    status := .proven
    prop := ``w18m_Lib_os_py_getenv_spec
    thm := some ``w18m_Lib_os_py_getenv_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-getenvb"
    pyFile := "Lib/os.py"
    pyFns := ["getenvb"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=ba817e674ae8d7ca)."
    source := "Lib/os.py:getenvb"
    status := .proven
    prop := ``w18m_Lib_os_py_getenvb_spec
    thm := some ``w18m_Lib_os_py_getenvb_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-spawnv"
    pyFile := "Lib/os.py"
    pyFns := ["spawnv"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=98adf5d658b0dc96)."
    source := "Lib/os.py:spawnv"
    status := .proven
    prop := ``w18m_Lib_os_py_spawnv_spec
    thm := some ``w18m_Lib_os_py_spawnv_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-spawnve"
    pyFile := "Lib/os.py"
    pyFns := ["spawnve"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a791c013cdb2993e)."
    source := "Lib/os.py:spawnve"
    status := .proven
    prop := ``w18m_Lib_os_py_spawnve_spec
    thm := some ``w18m_Lib_os_py_spawnve_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-spawnvp"
    pyFile := "Lib/os.py"
    pyFns := ["spawnvp"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=98adf5d658b0dc96)."
    source := "Lib/os.py:spawnvp"
    status := .proven
    prop := ``w18m_Lib_os_py_spawnvp_spec
    thm := some ``w18m_Lib_os_py_spawnvp_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-spawnvpe"
    pyFile := "Lib/os.py"
    pyFns := ["spawnvpe"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a791c013cdb2993e)."
    source := "Lib/os.py:spawnvpe"
    status := .proven
    prop := ``w18m_Lib_os_py_spawnvpe_spec
    thm := some ``w18m_Lib_os_py_spawnvpe_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-spawnl"
    pyFile := "Lib/os.py"
    pyFns := ["spawnl"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0582242f70dac884)."
    source := "Lib/os.py:spawnl"
    status := .proven
    prop := ``w18m_Lib_os_py_spawnl_spec
    thm := some ``w18m_Lib_os_py_spawnl_wp },
  { id := "bytecode-wp-w18m-Lib-os-py-spawnlp"
    pyFile := "Lib/os.py"
    pyFns := ["spawnlp"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0582242f70dac884)."
    source := "Lib/os.py:spawnlp"
    status := .proven
    prop := ``w18m_Lib_os_py_spawnlp_spec
    thm := some ``w18m_Lib_os_py_spawnlp_wp },
  { id := "bytecode-wp-w18m-Lib-pdb-py--ScriptTarget--safe-realpath"
    pyFile := "Lib/pdb.py"
    pyFns := ["_ScriptTarget._safe_realpath"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=ef5c2d33422063e7)."
    source := "Lib/pdb.py:_ScriptTarget._safe_realpath"
    status := .proven
    prop := ``w18m_Lib_pdb_py__ScriptTarget__safe_realpath_spec
    thm := some ``w18m_Lib_pdb_py__ScriptTarget__safe_realpath_wp },
  { id := "bytecode-wp-w18m-Lib-pdb-py-Pdb-reset"
    pyFile := "Lib/pdb.py"
    pyFns := ["Pdb.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7e08c3fc34cc0e64)."
    source := "Lib/pdb.py:Pdb.reset"
    status := .proven
    prop := ``w18m_Lib_pdb_py_Pdb_reset_spec
    thm := some ``w18m_Lib_pdb_py_Pdb_reset_wp },
  { id := "bytecode-wp-w18m-Lib-pdb-py-run"
    pyFile := "Lib/pdb.py"
    pyFns := ["run"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=b2acc8b5f29dbe5e)."
    source := "Lib/pdb.py:run"
    status := .proven
    prop := ``w18m_Lib_pdb_py_run_spec
    thm := some ``w18m_Lib_pdb_py_run_wp },
  { id := "bytecode-wp-w18m-Lib-pdb-py-runeval"
    pyFile := "Lib/pdb.py"
    pyFns := ["runeval"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8805d8ea9c06c178)."
    source := "Lib/pdb.py:runeval"
    status := .proven
    prop := ``w18m_Lib_pdb_py_runeval_spec
    thm := some ``w18m_Lib_pdb_py_runeval_wp },
  { id := "bytecode-wp-w18m-Lib-pdb-py-runctx"
    pyFile := "Lib/pdb.py"
    pyFns := ["runctx"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c3cb3066013911d5)."
    source := "Lib/pdb.py:runctx"
    status := .proven
    prop := ``w18m_Lib_pdb_py_runctx_spec
    thm := some ``w18m_Lib_pdb_py_runctx_wp },
  { id := "bytecode-wp-w18m-Lib-pdb-py-post-mortem"
    pyFile := "Lib/pdb.py"
    pyFns := ["post_mortem"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=56ffb011f205c5db)."
    source := "Lib/pdb.py:post_mortem"
    status := .proven
    prop := ``w18m_Lib_pdb_py_post_mortem_spec
    thm := some ``w18m_Lib_pdb_py_post_mortem_wp },
  { id := "bytecode-wp-w18m-Lib-pdb-py-pm"
    pyFile := "Lib/pdb.py"
    pyFns := ["pm"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=642672f4386baccd)."
    source := "Lib/pdb.py:pm"
    status := .proven
    prop := ``w18m_Lib_pdb_py_pm_spec
    thm := some ``w18m_Lib_pdb_py_pm_wp },
  { id := "bytecode-wp-w18m-Lib-pickle-py--Pickler-clear-memo"
    pyFile := "Lib/pickle.py"
    pyFns := ["_Pickler.clear_memo"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5db69bc62633563e)."
    source := "Lib/pickle.py:_Pickler.clear_memo"
    status := .proven
    prop := ``w18m_Lib_pickle_py__Pickler_clear_memo_spec
    thm := some ``w18m_Lib_pickle_py__Pickler_clear_memo_wp },
  { id := "bytecode-wp-w18m-Lib-pickle-py--Unpickler-load-binpersid"
    pyFile := "Lib/pickle.py"
    pyFns := ["_Unpickler.load_binpersid"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=b18b59c7df41efa1)."
    source := "Lib/pickle.py:_Unpickler.load_binpersid"
    status := .proven
    prop := ``w18m_Lib_pickle_py__Unpickler_load_binpersid_spec
    thm := some ``w18m_Lib_pickle_py__Unpickler_load_binpersid_wp },
  { id := "bytecode-wp-w18m-Lib-pkgutil-py-get-importer"
    pyFile := "Lib/pkgutil.py"
    pyFns := ["get_importer"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=d6506c3940115f69)."
    source := "Lib/pkgutil.py:get_importer"
    status := .proven
    prop := ``w18m_Lib_pkgutil_py_get_importer_spec
    thm := some ``w18m_Lib_pkgutil_py_get_importer_wp },
  { id := "bytecode-wp-w18m-Lib-platform-py--follow-symlinks"
    pyFile := "Lib/platform.py"
    pyFns := ["_follow_symlinks"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=37f19eb38f8b9f9e)."
    source := "Lib/platform.py:_follow_symlinks"
    status := .proven
    prop := ``w18m_Lib_platform_py__follow_symlinks_spec
    thm := some ``w18m_Lib_platform_py__follow_symlinks_wp },
  { id := "bytecode-wp-w18m-Lib-platform-py-uname-result---iter--"
    pyFile := "Lib/platform.py"
    pyFns := ["uname_result.__iter__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=ae36981fa40b40bf)."
    source := "Lib/platform.py:uname_result.__iter__"
    status := .proven
    prop := ``w18m_Lib_platform_py_uname_result___iter___spec
    thm := some ``w18m_Lib_platform_py_uname_result___iter___wp },
  { id := "bytecode-wp-w18m-Lib-platform-py-uname-result---len--"
    pyFile := "Lib/platform.py"
    pyFns := ["uname_result.__len__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=35f26138a6eba4ff)."
    source := "Lib/platform.py:uname_result.__len__"
    status := .proven
    prop := ``w18m_Lib_platform_py_uname_result___len___spec
    thm := some ``w18m_Lib_platform_py_uname_result___len___wp },
  { id := "bytecode-wp-w18m-Lib-platform-py-invalidate-caches"
    pyFile := "Lib/platform.py"
    pyFns := ["invalidate_caches"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=4a752fcae205e4a5)."
    source := "Lib/platform.py:invalidate_caches"
    status := .proven
    prop := ``w18m_Lib_platform_py_invalidate_caches_spec
    thm := some ``w18m_Lib_platform_py_invalidate_caches_wp },
  { id := "bytecode-wp-w18m-Lib-plistlib-py-UID---reduce--"
    pyFile := "Lib/plistlib.py"
    pyFns := ["UID.__reduce__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=87ed35c501854e9f)."
    source := "Lib/plistlib.py:UID.__reduce__"
    status := .proven
    prop := ``w18m_Lib_plistlib_py_UID___reduce___spec
    thm := some ``w18m_Lib_plistlib_py_UID___reduce___wp },
  { id := "bytecode-wp-w18m-Lib-plistlib-py-UID---hash--"
    pyFile := "Lib/plistlib.py"
    pyFns := ["UID.__hash__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/plistlib.py:UID.__hash__"
    status := .proven
    prop := ``w18m_Lib_plistlib_py_UID___hash___spec
    thm := some ``w18m_Lib_plistlib_py_UID___hash___wp },
  { id := "bytecode-wp-w18m-Lib-poplib-py-POP3-set-debuglevel"
    pyFile := "Lib/poplib.py"
    pyFns := ["POP3.set_debuglevel"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/poplib.py:POP3.set_debuglevel"
    status := .proven
    prop := ``w18m_Lib_poplib_py_POP3_set_debuglevel_spec
    thm := some ``w18m_Lib_poplib_py_POP3_set_debuglevel_wp },
  { id := "bytecode-wp-w18m-Lib-profile-py--Utils-runctx"
    pyFile := "Lib/profile.py"
    pyFns := ["_Utils.runctx"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=d8fa9eabd2ff8b66)."
    source := "Lib/profile.py:_Utils.runctx"
    status := .proven
    prop := ``w18m_Lib_profile_py__Utils_runctx_spec
    thm := some ``w18m_Lib_profile_py__Utils_runctx_wp },
  { id := "bytecode-wp-w18m-Lib-profile-py-Profile-fake-code---repr--"
    pyFile := "Lib/profile.py"
    pyFns := ["Profile.fake_code.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f66b0e0523000cd7)."
    source := "Lib/profile.py:Profile.fake_code.__repr__"
    status := .proven
    prop := ``w18m_Lib_profile_py_Profile_fake_code___repr___spec
    thm := some ``w18m_Lib_profile_py_Profile_fake_code___repr___wp },
  { id := "bytecode-wp-w18m-Lib-profile-py-Profile-fake-frame---init--"
    pyFile := "Lib/profile.py"
    pyFns := ["Profile.fake_frame.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7f893144c6de6ce7)."
    source := "Lib/profile.py:Profile.fake_frame.__init__"
    status := .proven
    prop := ``w18m_Lib_profile_py_Profile_fake_frame___init___spec
    thm := some ``w18m_Lib_profile_py_Profile_fake_frame___init___wp }
]

end PyLean.Bytecode.Wave18m
