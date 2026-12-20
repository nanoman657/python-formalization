import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 18 (Wave18ad): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave18ad

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_code : Code :=
{
  name := "set_completer_delims"
  qualname := "_ReadlineWrapper.set_completer_delims"
  flags := 150994947
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["frozenset", "config", "completer_delims"]
  localsplusnames := #["self", "delimiters"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "frozenset" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (g1 arg1 call3 arg0 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "frozenset" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "config" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (a6) "completer_delims" (call3) (rt5) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_wp : w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_spec := by
  unfold w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_code : Code :=
{
  name := "set_history_length"
  qualname := "_ReadlineWrapper.set_history_length"
  flags := 150994947
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["saved_history_length"]
  localsplusnames := #["self", "length"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "saved_history_length" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "saved_history_length" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_wp : w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_spec := by
  unfold w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___code : Code :=
{
  name := "__init__"
  qualname := "InvalidTerminal.__init__"
  flags := 150994947
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 4
  consts := #[.none]
  names := #["super", "__init__", "errno", "EIO"]
  localsplusnames := #["self", "message", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___code) →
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
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt16 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 g11 a14 arg1 call15 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___code) →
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
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "errno" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "EIO" (rt12) = .ok a14 rt13) →
    (methodParts (sa9) (rt13) = .ok none (rt13)) →
    (isFunction (sa9) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [a14, arg1]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___wp : w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___spec := by
  unfold w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_curses_ascii_py_isalnum_code : Code :=
{
  name := "isalnum"
  qualname := "isalnum"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["isalpha", "isdigit"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_curses_ascii_py_isalnum_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_isalnum_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isalpha" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_isalnum_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isalpha" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call3) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 call3 g7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_isalnum_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isalpha" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isdigit" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18ad_Lib_curses_ascii_py_isalnum_wp : w18ad_Lib_curses_ascii_py_isalnum_spec := by
  unfold w18ad_Lib_curses_ascii_py_isalnum_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_curses_ascii_py_isalpha_code : Code :=
{
  name := "isalpha"
  qualname := "isalpha"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["isupper", "islower"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_curses_ascii_py_isalpha_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_isalpha_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isupper" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_isalpha_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isupper" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call3) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 call3 g7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_isalpha_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isupper" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "islower" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18ad_Lib_curses_ascii_py_isalpha_wp : w18ad_Lib_curses_ascii_py_isalpha_spec := by
  unfold w18ad_Lib_curses_ascii_py_isalpha_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_curses_ascii_py_ispunct_code : Code :=
{
  name := "ispunct"
  qualname := "ispunct"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["isgraph", "isalnum"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_curses_ascii_py_ispunct_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_ispunct_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isgraph" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 arg0 call3 g7 call9 : Val) (tb11 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_ispunct_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isgraph" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isalnum" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok tb11 rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.bool (!(tb11))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_curses_ascii_py_ispunct_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isgraph" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call3) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18ad_Lib_curses_ascii_py_ispunct_wp : w18ad_Lib_curses_ascii_py_ispunct_spec := by
  unfold w18ad_Lib_curses_ascii_py_ispunct_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___code : Code :=
{
  name := "__init__"
  qualname := "ModuleBrowserTreeItem.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Create a TreeItem for the file.\n\nArgs:\n    file: Full path and module name.\n"]
  names := #["file"]
  localsplusnames := #["self", "file"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "file" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___wp : w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___spec := by
  unfold w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_code : Code :=
{
  name := "GetText"
  qualname := "ModuleBrowserTreeItem.GetText"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return the module name as the text string to display."]
  names := #["os", "path", "basename", "file"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt11 : Rt) (g1 a4 m6 self7 arg0 a9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "path" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "basename" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "file" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_wp : w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_spec := by
  unfold w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_code : Code :=
{
  name := "IsExpandable"
  qualname := "ModuleBrowserTreeItem.IsExpandable"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return True if Python file."]
  names := #["is_browseable_extension", "file"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "is_browseable_extension" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "is_browseable_extension" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "file" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_wp : w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_spec := by
  unfold w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___code : Code :=
{
  name := "__init__"
  qualname := "ChildBrowserTreeItem.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Create a TreeItem for a pyclbr class/function object."]
  names := #["obj", "name", "isinstance", "pyclbr", "Function", "isfunction"]
  localsplusnames := #["self", "obj"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "obj" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt6 rt8 rt9 rt12 rt13 : Rt) (arg1 arg0 a3 g5 g7 a10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "obj" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "name" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "name" (a3) (rt2) = .ok () rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "pyclbr" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "Function" (rt8) = .ok a10 rt9) →
    (methodParts (g5) (rt9) = .ok none (rt9)) →
    (isFunction (g5) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1, a10]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "isfunction" (call11) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___wp : w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___spec := by
  unfold w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_code : Code :=
{
  name := "IsEmpty"
  qualname := "IdleUserConfParser.IsEmpty"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Return True if no sections after removing empty sections."]
  names := #["RemoveEmptySections", "sections"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "RemoveEmptySections" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt12 : Rt) (arg0 m2 self3 call4 m7 self8 call9 : Val) (tb11 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "RemoveEmptySections" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "sections" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok tb11 rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.bool (!(tb11))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_wp : w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_spec := by
  unfold w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_config_py_IdleConf_SetOption_code : Code :=
{
  name := "SetOption"
  qualname := "IdleConf.SetOption"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Set section option to value in user config file."]
  names := #["userCfg", "SetOption"]
  localsplusnames := #["self", "configType", "section", "option", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_config_py_IdleConf_SetOption_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_IdleConf_SetOption_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "userCfg" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 : Rt) (arg0 a2 arg1 res3 m6 self7 arg2 arg3 arg4 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_IdleConf_SetOption_code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "userCfg" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (arg1) (rt1) = .ok res3 rt4) →
    (∀ ctx, om.getMethod ctx (res3) "SetOption" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg2, arg3, arg4]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_config_py_IdleConf_SetOption_wp : w18ad_Lib_idlelib_config_py_IdleConf_SetOption_spec := by
  unfold w18ad_Lib_idlelib_config_py_IdleConf_SetOption_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_code : Code :=
{
  name := "SaveUserCfgFiles"
  qualname := "IdleConf.SaveUserCfgFiles"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Write all loaded user configuration files to disk."]
  names := #["userCfg", "Save"]
  localsplusnames := #["self", "key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "userCfg" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg0 a2 it3 idx4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "userCfg" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt12 rt13 rt17 rt18 : Rt) (arg0 a2 it3 idx4 item6 idx7 a10 res11 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "userCfg" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "userCfg" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.binaryOp ctx 26 (a10) (item6) (rt9) = .ok res11 rt12) →
    (∀ ctx, om.getMethod ctx (res11) "Save" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) []) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ((rt17).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_wp : w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_spec := by
  unfold w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_config_py_ConfigChanges___init___code : Code :=
{
  name := "__init__"
  qualname := "ConfigChanges.__init__"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Create a page for each configuration file"]
  names := #["pages", "idleConf", "config_types", "append"]
  localsplusnames := #["self", "config_type"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_config_py_ConfigChanges___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_ConfigChanges___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "pages" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt8 rt9 : Rt) (arg0 g2 a5 it6 idx7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_ConfigChanges___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "pages" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "idleConf" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "config_types" (rt3) = .ok a5 rt4) →
    (∀ e c, (getIterStack e c (a5) : RM (List Val)) (rt4) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt8 rt11 rt13 rt14 rt15 rt16 rt18 rt22 rt24 rt25 : Rt) (arg0 g2 a5 it6 idx7 item9 idx10 mp12 a17 m19 self20 res21 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_ConfigChanges___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "pages" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "idleConf" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "config_types" (rt3) = .ok a5 rt4) →
    (∀ e c, (getIterStack e c (a5) : RM (List Val)) (rt4) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (1 < f.fast.size) →
    (mkDict (rt11) = .ok mp12 rt13) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp12) : RM Unit) (rt13) = .ok () rt14) →
    (∀ ctx, om.setItem ctx (arg0) (item9) (mp12) (rt14) = .ok () rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "pages" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "append" (rt16) = .ok (m19, self20) rt18) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (item9) (rt18) = .ok res21 rt22) →
    (methodParts (m19) (rt22) = .ok none (rt22)) →
    (isFunction (m19) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [res21]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ((rt24).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt24) = .ok none rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_config_py_ConfigChanges___init___wp : w18ad_Lib_idlelib_config_py_ConfigChanges___init___spec := by
  unfold w18ad_Lib_idlelib_config_py_ConfigChanges___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_config_py_ConfigChanges_clear_code : Code :=
{
  name := "clear"
  qualname := "ConfigChanges.clear"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Clear all 4 pages.\n\nCalled in save_all after saving to idleConf.\nXXX Mark window *title* when there are changes; unmark here.\n"]
  names := #["pages", "clear"]
  localsplusnames := #["self", "page"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_config_py_ConfigChanges_clear_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_ConfigChanges_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pages" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg0 a2 it3 idx4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_ConfigChanges_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pages" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt13 rt14 : Rt) (arg0 a2 it3 idx4 item6 idx7 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_config_py_ConfigChanges_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pages" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item6) "clear" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ((rt13).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_config_py_ConfigChanges_clear_wp : w18ad_Lib_idlelib_config_py_ConfigChanges_clear_spec := by
  unfold w18ad_Lib_idlelib_config_py_ConfigChanges_clear_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_configdialog_py_VarTrace___init___code : Code :=
{
  name := "__init__"
  qualname := "VarTrace.__init__"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Store Tk variables and callbacks.\n\nuntraced: List of tuples (var, callback)\n    that do not have the callback attached\n    to the Tk var.\ntraced: List of tuples (var, callback) where\n    that callback has been attached to the var.\n"]
  names := #["untraced", "traced"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_configdialog_py_VarTrace___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_configdialog_py_VarTrace___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "untraced" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_configdialog_py_VarTrace___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "untraced" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "traced" (.ref (rt1).heap.size) ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_configdialog_py_VarTrace___init___wp : w18ad_Lib_idlelib_configdialog_py_VarTrace___init___spec := by
  unfold w18ad_Lib_idlelib_configdialog_py_VarTrace___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_code : Code :=
{
  name := "clear"
  qualname := "VarTrace.clear"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Clear lists (for tests)."]
  names := #["untraced", "clear", "traced"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "untraced" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt14 : Rt) (arg0 a2 m4 self5 call6 a9 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "untraced" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "clear" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "traced" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "clear" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_wp : w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_spec := by
  unfold w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugger_py_Idb___init___code : Code :=
{
  name := "__init__"
  qualname := "Idb.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.none]
  names := #["gui", "super", "__init__"]
  localsplusnames := #["self", "gui", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugger_py_Idb___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg1 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_py_Idb___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "gui" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (cf2 arg1 arg0 g4 dv6 sup8 sa10 call12 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_py_Idb___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "gui" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (methodParts (sa10) (rt11) = .ok none (rt11)) →
    (isFunction (sa10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugger_py_Idb___init___wp : w18ad_Lib_idlelib_debugger_py_Idb___init___spec := by
  unfold w18ad_Lib_idlelib_debugger_py_Idb___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___code : Code :=
{
  name := "__init__"
  qualname := "IdbAdapter.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["idb"]
  localsplusnames := #["self", "idb"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "idb" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "idb" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___wp : w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___spec := by
  unfold w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_code : Code :=
{
  name := "set_step"
  qualname := "IdbAdapter.set_step"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["idb", "set_step"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "idb" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "idb" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "set_step" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_wp : w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_spec := by
  unfold w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_code : Code :=
{
  name := "set_quit"
  qualname := "IdbAdapter.set_quit"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["idb", "set_quit"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "idb" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "idb" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "set_quit" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_wp : w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_spec := by
  unfold w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_code : Code :=
{
  name := "set_continue"
  qualname := "IdbAdapter.set_continue"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["idb", "set_continue"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "idb" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "idb" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "set_continue" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_wp : w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_spec := by
  unfold w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___code : Code :=
{
  name := "__init__"
  qualname := "ObjectTreeItem.__init__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["labeltext", "object", "setfunction"]
  localsplusnames := #["self", "labeltext", "object_", "setfunction"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "labeltext" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 : Rt) (arg1 arg0 arg2 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.setAttr ctx (arg0) "labeltext" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "object" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "setfunction" (arg3) (rt2) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___wp : w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___spec := by
  unfold w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_code : Code :=
{
  name := "GetText"
  qualname := "ObjectTreeItem.GetText"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["myrepr", "repr", "object"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "myrepr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 : Rt) (g1 m4 self5 arg0 a7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "myrepr" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "repr" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "object" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_wp : w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_spec := by
  unfold w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_code : Code :=
{
  name := "keys"
  qualname := "SequenceTreeItem.keys"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["range", "len", "object"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "range" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 : Rt) (g1 g3 arg0 a6 call7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "range" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "len" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (arg0) "object" (rt4) = .ok a6 rt5) →
    (methodParts (g3) (rt5) = .ok none (rt5)) →
    (isFunction (g3) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_wp : w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_spec := by
  unfold w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_code : Code :=
{
  name := "keys"
  qualname := "DictTreeItem.keys"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["list", "object", "sort"]
  localsplusnames := #["self", "keys"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[152, 16, 42, 0, 170, 2, 47, 3]
}

def w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 : Rt) (g1 arg0 a4 call5 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "object" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "sort" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call5) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_wp : w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_spec := by
  unfold w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_delegator_py_Delegator___init___code : Code :=
{
  name := "__init__"
  qualname := "Delegator.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["delegate", "set", "_Delegator__cache"]
  localsplusnames := #["self", "delegate"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_delegator_py_Delegator___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "delegate" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 : Rt) (arg1 arg0 g2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "delegate" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "set" r = .ok g2 { r with rt := rt3 }) →
    (methodParts (g2) (rt3) = .ok none (rt3)) →
    (isFunction (g2) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) []) [] (rt3) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_Delegator__cache" (call4) (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_delegator_py_Delegator___init___wp : w18ad_Lib_idlelib_delegator_py_Delegator___init___spec := by
  unfold w18ad_Lib_idlelib_delegator_py_Delegator___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_delegator_py_Delegator___getattr___code : Code :=
{
  name := "__getattr__"
  qualname := "Delegator.__getattr__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["getattr", "delegate", "setattr", "_Delegator__cache", "add"]
  localsplusnames := #["self", "name", "attr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_delegator_py_Delegator___getattr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator___getattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt17 : Rt) (g1 arg0 a4 arg1 call5 g7 call9 a12 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator___getattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "delegate" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg1]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "setattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, arg1, call5]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_Delegator__cache" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "add" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg1]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call5) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_delegator_py_Delegator___getattr___wp : w18ad_Lib_idlelib_delegator_py_Delegator___getattr___spec := by
  unfold w18ad_Lib_idlelib_delegator_py_Delegator___getattr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_code : Code :=
{
  name := "resetcache"
  qualname := "Delegator.resetcache"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Removes added attributes while leaving original attributes."]
  names := #["_Delegator__cache", "delattr", "AttributeError", "clear"]
  localsplusnames := #["self", "key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[147, 11, 62, 4, 190, 11, 65, 13, 7, 193, 12, 1, 65, 13, 7]
}

def w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_Delegator__cache" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt7 rt9 rt13 : Rt) (arg0 a2 it3 idx4 a8 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_Delegator__cache" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_Delegator__cache" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "clear" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt12 rt13 rt14 rt16 rt20 : Rt) (arg0 a2 it3 idx4 item6 idx7 g9 call11 a15 m17 self18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_Delegator__cache" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "delattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, item6]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ((rt12).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt12) = .ok none rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "_Delegator__cache" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "clear" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_wp : w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_spec := by
  unfold w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_code : Code :=
{
  name := "setdelegate"
  qualname := "Delegator.setdelegate"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Reset attributes and change delegate."]
  names := #["resetcache", "delegate"]
  localsplusnames := #["self", "delegate"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "resetcache" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg0 m2 self3 call4 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "resetcache" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "delegate" (arg1) (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_wp : w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_spec := by
  unfold w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w18ad-Lib--pyrepl-readline-py--ReadlineWrapper-set-completer-delims"
    pyFile := "Lib/_pyrepl/readline.py"
    pyFns := ["_ReadlineWrapper.set_completer_delims"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5e9262fc3bc52010)."
    source := "Lib/_pyrepl/readline.py:_ReadlineWrapper.set_completer_delims"
    status := .proven
    prop := ``w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_spec
    thm := some ``w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_completer_delims_wp },
  { id := "bytecode-wp-w18ad-Lib--pyrepl-readline-py--ReadlineWrapper-set-history-length"
    pyFile := "Lib/_pyrepl/readline.py"
    pyFns := ["_ReadlineWrapper.set_history_length"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/_pyrepl/readline.py:_ReadlineWrapper.set_history_length"
    status := .proven
    prop := ``w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_spec
    thm := some ``w18ad_Lib__pyrepl_readline_py__ReadlineWrapper_set_history_length_wp },
  { id := "bytecode-wp-w18ad-Lib--pyrepl-unix-console-py-InvalidTerminal---init--"
    pyFile := "Lib/_pyrepl/unix_console.py"
    pyFns := ["InvalidTerminal.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a62e6107e2f00559)."
    source := "Lib/_pyrepl/unix_console.py:InvalidTerminal.__init__"
    status := .proven
    prop := ``w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___spec
    thm := some ``w18ad_Lib__pyrepl_unix_console_py_InvalidTerminal___init___wp },
  { id := "bytecode-wp-w18ad-Lib-curses-ascii-py-isalnum"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["isalnum"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=4fa47ae42bf357c6)."
    source := "Lib/curses/ascii.py:isalnum"
    status := .proven
    prop := ``w18ad_Lib_curses_ascii_py_isalnum_spec
    thm := some ``w18ad_Lib_curses_ascii_py_isalnum_wp },
  { id := "bytecode-wp-w18ad-Lib-curses-ascii-py-isalpha"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["isalpha"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=4fa47ae42bf357c6)."
    source := "Lib/curses/ascii.py:isalpha"
    status := .proven
    prop := ``w18ad_Lib_curses_ascii_py_isalpha_spec
    thm := some ``w18ad_Lib_curses_ascii_py_isalpha_wp },
  { id := "bytecode-wp-w18ad-Lib-curses-ascii-py-ispunct"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["ispunct"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=938f10c1f84b75e8)."
    source := "Lib/curses/ascii.py:ispunct"
    status := .proven
    prop := ``w18ad_Lib_curses_ascii_py_ispunct_spec
    thm := some ``w18ad_Lib_curses_ascii_py_ispunct_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-browser-py-ModuleBrowserTreeItem---init--"
    pyFile := "Lib/idlelib/browser.py"
    pyFns := ["ModuleBrowserTreeItem.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/idlelib/browser.py:ModuleBrowserTreeItem.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___spec
    thm := some ``w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-browser-py-ModuleBrowserTreeItem-GetText"
    pyFile := "Lib/idlelib/browser.py"
    pyFns := ["ModuleBrowserTreeItem.GetText"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=3e6eedee94d5f34d)."
    source := "Lib/idlelib/browser.py:ModuleBrowserTreeItem.GetText"
    status := .proven
    prop := ``w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_spec
    thm := some ``w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_GetText_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-browser-py-ModuleBrowserTreeItem-IsExpandable"
    pyFile := "Lib/idlelib/browser.py"
    pyFns := ["ModuleBrowserTreeItem.IsExpandable"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/idlelib/browser.py:ModuleBrowserTreeItem.IsExpandable"
    status := .proven
    prop := ``w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_spec
    thm := some ``w18ad_Lib_idlelib_browser_py_ModuleBrowserTreeItem_IsExpandable_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-browser-py-ChildBrowserTreeItem---init--"
    pyFile := "Lib/idlelib/browser.py"
    pyFns := ["ChildBrowserTreeItem.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=7abd62b6f12cb5a5)."
    source := "Lib/idlelib/browser.py:ChildBrowserTreeItem.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___spec
    thm := some ``w18ad_Lib_idlelib_browser_py_ChildBrowserTreeItem___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-config-py-IdleUserConfParser-IsEmpty"
    pyFile := "Lib/idlelib/config.py"
    pyFns := ["IdleUserConfParser.IsEmpty"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=71e33b038cfc8b34)."
    source := "Lib/idlelib/config.py:IdleUserConfParser.IsEmpty"
    status := .proven
    prop := ``w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_spec
    thm := some ``w18ad_Lib_idlelib_config_py_IdleUserConfParser_IsEmpty_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-config-py-IdleConf-SetOption"
    pyFile := "Lib/idlelib/config.py"
    pyFns := ["IdleConf.SetOption"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=190115a6c84695d9)."
    source := "Lib/idlelib/config.py:IdleConf.SetOption"
    status := .proven
    prop := ``w18ad_Lib_idlelib_config_py_IdleConf_SetOption_spec
    thm := some ``w18ad_Lib_idlelib_config_py_IdleConf_SetOption_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-config-py-IdleConf-SaveUserCfgFiles"
    pyFile := "Lib/idlelib/config.py"
    pyFns := ["IdleConf.SaveUserCfgFiles"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=15db45335dab2245)."
    source := "Lib/idlelib/config.py:IdleConf.SaveUserCfgFiles"
    status := .proven
    prop := ``w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_spec
    thm := some ``w18ad_Lib_idlelib_config_py_IdleConf_SaveUserCfgFiles_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-config-py-ConfigChanges---init--"
    pyFile := "Lib/idlelib/config.py"
    pyFns := ["ConfigChanges.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=c6d5630b219cf64f)."
    source := "Lib/idlelib/config.py:ConfigChanges.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_config_py_ConfigChanges___init___spec
    thm := some ``w18ad_Lib_idlelib_config_py_ConfigChanges___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-config-py-ConfigChanges-clear"
    pyFile := "Lib/idlelib/config.py"
    pyFns := ["ConfigChanges.clear"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=092917b8c82af7a7)."
    source := "Lib/idlelib/config.py:ConfigChanges.clear"
    status := .proven
    prop := ``w18ad_Lib_idlelib_config_py_ConfigChanges_clear_spec
    thm := some ``w18ad_Lib_idlelib_config_py_ConfigChanges_clear_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-configdialog-py-VarTrace---init--"
    pyFile := "Lib/idlelib/configdialog.py"
    pyFns := ["VarTrace.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=ffc2f99892d36001)."
    source := "Lib/idlelib/configdialog.py:VarTrace.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_configdialog_py_VarTrace___init___spec
    thm := some ``w18ad_Lib_idlelib_configdialog_py_VarTrace___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-configdialog-py-VarTrace-clear"
    pyFile := "Lib/idlelib/configdialog.py"
    pyFns := ["VarTrace.clear"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=41a0d3350e7605d1)."
    source := "Lib/idlelib/configdialog.py:VarTrace.clear"
    status := .proven
    prop := ``w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_spec
    thm := some ``w18ad_Lib_idlelib_configdialog_py_VarTrace_clear_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugger-py-Idb---init--"
    pyFile := "Lib/idlelib/debugger.py"
    pyFns := ["Idb.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=698d877bc6b75b24)."
    source := "Lib/idlelib/debugger.py:Idb.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugger_py_Idb___init___spec
    thm := some ``w18ad_Lib_idlelib_debugger_py_Idb___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugger-r-py-IdbAdapter---init--"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["IdbAdapter.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/idlelib/debugger_r.py:IdbAdapter.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___spec
    thm := some ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugger-r-py-IdbAdapter-set-step"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["IdbAdapter.set_step"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5db69bc62633563e)."
    source := "Lib/idlelib/debugger_r.py:IdbAdapter.set_step"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_spec
    thm := some ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_step_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugger-r-py-IdbAdapter-set-quit"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["IdbAdapter.set_quit"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5db69bc62633563e)."
    source := "Lib/idlelib/debugger_r.py:IdbAdapter.set_quit"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_spec
    thm := some ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_quit_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugger-r-py-IdbAdapter-set-continue"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["IdbAdapter.set_continue"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5db69bc62633563e)."
    source := "Lib/idlelib/debugger_r.py:IdbAdapter.set_continue"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_spec
    thm := some ``w18ad_Lib_idlelib_debugger_r_py_IdbAdapter_set_continue_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugobj-py-ObjectTreeItem---init--"
    pyFile := "Lib/idlelib/debugobj.py"
    pyFns := ["ObjectTreeItem.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=8b43bfdd7fdb23cc)."
    source := "Lib/idlelib/debugobj.py:ObjectTreeItem.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___spec
    thm := some ``w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugobj-py-ObjectTreeItem-GetText"
    pyFile := "Lib/idlelib/debugobj.py"
    pyFns := ["ObjectTreeItem.GetText"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=75c785298b9574ee)."
    source := "Lib/idlelib/debugobj.py:ObjectTreeItem.GetText"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_spec
    thm := some ``w18ad_Lib_idlelib_debugobj_py_ObjectTreeItem_GetText_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugobj-py-SequenceTreeItem-keys"
    pyFile := "Lib/idlelib/debugobj.py"
    pyFns := ["SequenceTreeItem.keys"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=bc01ba563981d767)."
    source := "Lib/idlelib/debugobj.py:SequenceTreeItem.keys"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_spec
    thm := some ``w18ad_Lib_idlelib_debugobj_py_SequenceTreeItem_keys_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-debugobj-py-DictTreeItem-keys"
    pyFile := "Lib/idlelib/debugobj.py"
    pyFns := ["DictTreeItem.keys"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=361f167854c34aa9)."
    source := "Lib/idlelib/debugobj.py:DictTreeItem.keys"
    status := .proven
    prop := ``w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_spec
    thm := some ``w18ad_Lib_idlelib_debugobj_py_DictTreeItem_keys_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-delegator-py-Delegator---init--"
    pyFile := "Lib/idlelib/delegator.py"
    pyFns := ["Delegator.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=17062d9a375b74f2)."
    source := "Lib/idlelib/delegator.py:Delegator.__init__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_delegator_py_Delegator___init___spec
    thm := some ``w18ad_Lib_idlelib_delegator_py_Delegator___init___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-delegator-py-Delegator---getattr--"
    pyFile := "Lib/idlelib/delegator.py"
    pyFns := ["Delegator.__getattr__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=86be2979f8192712)."
    source := "Lib/idlelib/delegator.py:Delegator.__getattr__"
    status := .proven
    prop := ``w18ad_Lib_idlelib_delegator_py_Delegator___getattr___spec
    thm := some ``w18ad_Lib_idlelib_delegator_py_Delegator___getattr___wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-delegator-py-Delegator-resetcache"
    pyFile := "Lib/idlelib/delegator.py"
    pyFns := ["Delegator.resetcache"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=928072e252633226)."
    source := "Lib/idlelib/delegator.py:Delegator.resetcache"
    status := .proven
    prop := ``w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_spec
    thm := some ``w18ad_Lib_idlelib_delegator_py_Delegator_resetcache_wp },
  { id := "bytecode-wp-w18ad-Lib-idlelib-delegator-py-Delegator-setdelegate"
    pyFile := "Lib/idlelib/delegator.py"
    pyFns := ["Delegator.setdelegate"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=960b602aca7dbcea)."
    source := "Lib/idlelib/delegator.py:Delegator.setdelegate"
    status := .proven
    prop := ``w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_spec
    thm := some ``w18ad_Lib_idlelib_delegator_py_Delegator_setdelegate_wp }
]

end PyLean.Bytecode.Wave18ad
