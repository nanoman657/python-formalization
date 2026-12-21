import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 8 (Wave8j): 24 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave8j

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w8j_Lib_logging___init___py_Handler_format_code : Code :=
{
  name := "format"
  qualname := "Handler.format"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nFormat the specified record.\n\nIf a formatter is set, use it. Otherwise, use the default formatter\nfor the module.\n"]
  names := #["formatter", "_defaultFormatter", "format"]
  localsplusnames := #["self", "record", "fmt"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 6 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Handler_format_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_format_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 : Rt) (arg0 a2 a6 m8 self9 arg1 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_format_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" (rt4) = .ok a6 rt5) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (a6) "format" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 : Rt) (arg0 a2 g5 m8 self9 arg1 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_format_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_defaultFormatter" r = .ok g5 { r with rt := rt6 }) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (g5) "format" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Handler_format_wp : w8j_Lib_logging___init___py_Handler_format_spec := by
  unfold w8j_Lib_logging___init___py_Handler_format_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Handler_emit_code : Code :=
{
  name := "emit"
  qualname := "Handler.emit"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nDo whatever it takes to actually log the specified logging record.\n\nThis version is intended to be implemented by subclasses and so\nraises a NotImplementedError.\n", .str "emit must be implemented by Handler subclasses"]
  names := #["NotImplementedError"]
  localsplusnames := #["self", "record"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w8j_Lib_logging___init___py_Handler_emit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_emit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NotImplementedError" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 call3 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_emit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NotImplementedError" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "emit must be implemented by Handler subclasses"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call3) (Val.null) (rt4) = .error (.exc ev5) rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 12 } (ev5) (rt6)))

theorem w8j_Lib_logging___init___py_Handler_emit_wp : w8j_Lib_logging___init___py_Handler_emit_spec := by
  unfold w8j_Lib_logging___init___py_Handler_emit_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Handler_handle_code : Code :=
{
  name := "handle"
  qualname := "Handler.handle"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nConditionally emit the specified logging record.\n\nEmission depends on filters which may have been added to the handler.\nWrap the actual emission of the record with acquisition/release of\nthe I/O thread lock.\n\nReturns an instance of the log record that was emitted\nif it passed all filters, otherwise a false value is returned.\n"]
  names := #["filter", "isinstance", "LogRecord", "lock", "emit"]
  localsplusnames := #["self", "record", "rv"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 49 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 7, 18, 65, 37, 5, 193, 37, 11, 65, 54, 9]
}

def w8j_Lib_logging___init___py_Handler_handle_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt20 rt23 rt25 rt26 rt30 rt32 : Rt) (arg0 m2 self3 arg1 call4 g6 g8 call10 a17 sm18 sself19 sm21 sself22 call24 m27 self28 call29 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "LogRecord" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g6) (rt9) = .ok none (rt9)) →
    (isFunction (g6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call4, g8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt13) = .ok true rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "lock" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.lookupSpecial ctx (a17) (specialName 1) (rt16) = .ok (some (sm18, sself19)) rt20) →
    (∀ ctx, om.lookupSpecial ctx (a17) (specialName 0) (rt20) = .ok (some (sm21, sself22)) rt23) →
    (methodParts (sm21) (rt23) = .ok none (rt23)) →
    (isFunction (sm21) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (sm21) (withSelf (sself22) []) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "emit" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [call4]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (sm18) (rt30) = .ok none (rt30)) →
    (isFunction (sm18) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (sm18) (withSelf (sself19) [.none, .none, .none]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (call4) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (arg0 m2 self3 arg1 call4 g6 g8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "LogRecord" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g6) (rt9) = .ok none (rt9)) →
    (isFunction (g6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call4, g8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt13) = .ok false rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call4) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt20 rt23 rt25 rt26 rt30 rt32 : Rt) (arg0 m2 self3 arg1 call4 g6 g8 call10 a17 sm18 sself19 sm21 sself22 call24 m27 self28 call29 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "LogRecord" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g6) (rt9) = .ok none (rt9)) →
    (isFunction (g6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call4, g8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ ctx, om.isTrue ctx (call4) (rt13) = .ok true rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "lock" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.lookupSpecial ctx (a17) (specialName 1) (rt16) = .ok (some (sm18, sself19)) rt20) →
    (∀ ctx, om.lookupSpecial ctx (a17) (specialName 0) (rt20) = .ok (some (sm21, sself22)) rt23) →
    (methodParts (sm21) (rt23) = .ok none (rt23)) →
    (isFunction (sm21) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (sm21) (withSelf (sself22) []) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "emit" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [arg1]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (sm18) (rt30) = .ok none (rt30)) →
    (isFunction (sm18) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (sm18) (withSelf (sself19) [.none, .none, .none]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (call4) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (arg0 m2 self3 arg1 call4 g6 g8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "LogRecord" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g6) (rt9) = .ok none (rt9)) →
    (isFunction (g6) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call4, g8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ ctx, om.isTrue ctx (call4) (rt13) = .ok false rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call4) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Handler_handle_wp : w8j_Lib_logging___init___py_Handler_handle_spec := by
  unfold w8j_Lib_logging___init___py_Handler_handle_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Handler___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Handler.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "<", .str " (", .str ")>"]
  names := #["getLevelName", "level", "__class__", "__name__"]
  localsplusnames := #["self", "level"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Handler___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLevelName" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt12 rt14 : Rt) (g1 arg0 a4 call5 a8 a10 : Val) (cv11 cv13 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Handler___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLevelName" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "level" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "__name__" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.str ctx (a10) (rt9) = .ok (.str cv11) rt12) →
    (∀ ctx, om.str ctx (call5) (rt12) = .ok (.str cv13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv11, Val.str " (", Val.str cv13, Val.str ")>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Handler___repr___wp : w8j_Lib_logging___init___py_Handler___repr___spec := by
  unfold w8j_Lib_logging___init___py_Handler___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_StreamHandler___init___code : Code :=
{
  name := "__init__"
  qualname := "StreamHandler.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nInitialize the handler.\n\nIf stream is not specified, sys.stderr is used.\n"]
  names := #["Handler", "__init__", "sys", "stderr", "stream"]
  localsplusnames := #["self", "stream"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_StreamHandler___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Handler" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 : Rt) (g1 m4 self5 arg0 call6 arg1 g8 a11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Handler" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "sys" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "stderr" (rt9) = .ok a11 rt10) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (a11) (rt10) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 : Rt) (g1 m4 self5 arg0 call6 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Handler" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_StreamHandler___init___wp : w8j_Lib_logging___init___py_StreamHandler___init___spec := by
  unfold w8j_Lib_logging___init___py_StreamHandler___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_StreamHandler_flush_code : Code :=
{
  name := "flush"
  qualname := "StreamHandler.flush"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nFlushes the stream.\n", .str "flush"]
  names := #["lock", "stream", "hasattr", "flush"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[150, 65, 9, 65, 41, 5, 193, 41, 11, 65, 58, 9]
}

def w8j_Lib_logging___init___py_StreamHandler_flush_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler_flush_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler_flush_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok false rt14) →
    (methodParts (sm3) (rt14) = .ok none (rt14)) →
    (isFunction (sm3) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt17 rt20 rt22 rt23 rt25 rt29 rt31 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g15 a18 call19 a24 m26 self27 call28 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler_flush_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt16) = .ok a18 rt17) →
    (methodParts (g15) (rt17) = .ok none (rt17)) →
    (isFunction (g15) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [a18, .str "flush"]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "flush" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (sm3) (rt29) = .ok none (rt29)) →
    (isFunction (sm3) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt17 rt20 rt22 rt24 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g15 a18 call19 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler_flush_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt16) = .ok a18 rt17) →
    (methodParts (g15) (rt17) = .ok none (rt17)) →
    (isFunction (g15) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [a18, .str "flush"]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (methodParts (sm3) (rt22) = .ok none (rt22)) →
    (isFunction (sm3) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_StreamHandler_flush_wp : w8j_Lib_logging___init___py_StreamHandler_flush_spec := by
  unfold w8j_Lib_logging___init___py_StreamHandler_flush_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_StreamHandler_setStream_code : Code :=
{
  name := "setStream"
  qualname := "StreamHandler.setStream"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nSets the StreamHandler's stream to the specified value,\nif it is different.\n\nReturns the old stream, if the stream was changed, or None\nif it wasn't.\n"]
  names := #["stream", "lock", "flush"]
  localsplusnames := #["self", "stream", "result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[181, 23, 65, 22, 5, 193, 22, 11, 65, 39, 9]
}

def w8j_Lib_logging___init___py_StreamHandler_setStream_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler_setStream_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "stream" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler_setStream_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "stream" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt12 rt14 rt15 rt19 rt20 rt22 : Rt) (arg1 arg0 a2 a4 a6 sm7 sself8 sm10 sself11 call13 m16 self17 call18 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_StreamHandler_setStream_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "stream" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "lock" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 1) (rt5) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (a6) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) (rt19) = .ok () rt20) →
    (methodParts (sm7) (rt20) = .ok none (rt20)) →
    (isFunction (sm7) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (a4) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_StreamHandler_setStream_wp : w8j_Lib_logging___init___py_StreamHandler_setStream_spec := by
  unfold w8j_Lib_logging___init___py_StreamHandler_setStream_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_FileHandler_close_code : Code :=
{
  name := "close"
  qualname := "FileHandler.close"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "\nCloses the stream.\n", .str "close"]
  names := #["lock", "stream", "flush", "hasattr", "close", "StreamHandler"]
  localsplusnames := #["self", "stream"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[150, 1, 67, 37, 5, 152, 18, 67, 11, 4, 171, 16, 66, 16, 4, 187, 53, 67, 11, 4, 193, 48, 21, 67, 37, 5, 194, 16, 56, 67, 8, 7, 195, 8, 3, 67, 11, 4, 195, 11, 23, 67, 34, 7, 195, 34, 3, 67, 37, 5, 195, 37, 11, 67, 54, 9]
}

def w8j_Lib_logging___init___py_FileHandler_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt16 rt17 rt21 rt23 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 g15 m18 self19 call20 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "StreamHandler" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getMethod ctx (g15) "close" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [arg0]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt15 rt19 rt20 rt22 rt24 rt26 rt28 rt29 rt33 rt35 rt36 rt40 rt42 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 m16 self17 call18 a21 g23 call25 m30 self31 call32 g34 m37 self38 call39 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt19) = .ok a21 rt20) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (.none) (rt20) = .ok () rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "hasattr" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g23) (rt24) = .ok none (rt24)) →
    (isFunction (g23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [a21, .str "close"]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok true rt28) →
    (∀ ctx, om.getMethod ctx (a21) "close" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "StreamHandler" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getMethod ctx (g34) "close" (rt35) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [arg0]) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (methodParts (sm3) (rt40) = .ok none (rt40)) →
    (isFunction (sm3) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt11 rt14 rt15 rt19 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt35 rt37 : Rt) (arg0 a2 sm3 sself4 sm6 sself7 call9 a12 m16 self17 call18 a21 g23 call25 g29 m32 self33 call34 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 1) (rt1) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (a2) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok true rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "flush" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt19) = .ok a21 rt20) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (.none) (rt20) = .ok () rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "hasattr" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g23) (rt24) = .ok none (rt24)) →
    (isFunction (g23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [a21, .str "close"]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok false rt28) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "StreamHandler" r = .ok g29 { r with rt := rt30 }) →
    (∀ ctx, om.getMethod ctx (g29) "close" (rt30) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [arg0]) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (methodParts (sm3) (rt35) = .ok none (rt35)) →
    (isFunction (sm3) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_FileHandler_close_wp : w8j_Lib_logging___init___py_FileHandler_close_spec := by
  unfold w8j_Lib_logging___init___py_FileHandler_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_FileHandler_emit_code : Code :=
{
  name := "emit"
  qualname := "FileHandler.emit"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nEmit a record.\n\nIf the stream was not opened because 'delay' was specified in the\nconstructor, open it before calling the superclass's emit.\n\nIf stream is not open, current mode is 'w' and `_closed=True`, record\nwill not be emitted (see Issue #42378).\n", .str "w"]
  names := #["stream", "mode", "_closed", "_open", "Exception", "handleError", "StreamHandler", "emit"]
  localsplusnames := #["self", "record"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[180, 21, 65, 52, 0, 193, 52, 28, 66, 20, 3, 194, 19, 1, 66, 20, 3]
}

def w8j_Lib_logging___init___py_FileHandler_emit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler_emit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stream" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt13 : Rt) (arg0 a2 a4 g7 m10 self11 arg1 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler_emit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "stream" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "StreamHandler" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getMethod ctx (g7) "emit" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg0, arg1]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler_emit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "stream" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_FileHandler_emit_wp : w8j_Lib_logging___init___py_FileHandler_emit_spec := by
  unfold w8j_Lib_logging___init___py_FileHandler_emit_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_FileHandler___repr___code : Code :=
{
  name := "__repr__"
  qualname := "FileHandler.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "<", .str " ", .str " (", .str ")>"]
  names := #["getLevelName", "level", "__class__", "__name__", "baseFilename"]
  localsplusnames := #["self", "level"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_FileHandler___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLevelName" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt12 rt13 rt16 rt18 : Rt) (g1 arg0 a4 call5 a8 a10 a14 : Val) (cv11 cv15 cv17 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_FileHandler___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLevelName" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "level" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "__name__" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.str ctx (a10) (rt9) = .ok (.str cv11) rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "baseFilename" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.str ctx (a14) (rt13) = .ok (.str cv15) rt16) →
    (∀ ctx, om.str ctx (call5) (rt16) = .ok (.str cv17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv11, Val.str " ", Val.str cv15, Val.str " (", Val.str cv17, Val.str ")>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_FileHandler___repr___wp : w8j_Lib_logging___init___py_FileHandler___repr___spec := by
  unfold w8j_Lib_logging___init___py_FileHandler___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_PlaceHolder_append_code : Code :=
{
  name := "append"
  qualname := "PlaceHolder.append"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "\nAdd the specified logger as a child of this placeholder.\n"]
  names := #["loggerMap"]
  localsplusnames := #["self", "alogger"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_PlaceHolder_append_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_PlaceHolder_append_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "loggerMap" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_PlaceHolder_append_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "loggerMap" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.contains ctx (a2) (arg1) (rt1) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 : Rt) (arg1 arg0 a2 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_PlaceHolder_append_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "loggerMap" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.contains ctx (a2) (arg1) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "loggerMap" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setItem ctx (a6) (arg1) (.none) (rt5) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_PlaceHolder_append_wp : w8j_Lib_logging___init___py_PlaceHolder_append_spec := by
  unfold w8j_Lib_logging___init___py_PlaceHolder_append_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_setLoggerClass_code : Code :=
{
  name := "setLoggerClass"
  qualname := "setLoggerClass"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nSet the class to be used when instantiating a logger. The class should\ndefine __init__() such that only a name argument is required, and the\n__init__() should call Logger.__init__()\n", .str "logger not derived from logging.Logger: "]
  names := #["Logger", "issubclass", "TypeError", "__name__", "_loggerClass"]
  localsplusnames := #["klass"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_GLOBAL, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_setLoggerClass_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_setLoggerClass_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w8j_Lib_logging___init___py_setLoggerClass_wp : w8j_Lib_logging___init___py_setLoggerClass_spec := by
  unfold w8j_Lib_logging___init___py_setLoggerClass_spec
  intros
  bytecode_wp

def w8j_Lib_logging___init___py_Manager_setLoggerClass_code : Code :=
{
  name := "setLoggerClass"
  qualname := "Manager.setLoggerClass"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nSet the class to be used when instantiating a logger with this Manager.\n", .str "logger not derived from logging.Logger: "]
  names := #["Logger", "issubclass", "TypeError", "__name__", "loggerClass"]
  localsplusnames := #["self", "klass"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Manager_setLoggerClass_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Manager_setLoggerClass_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w8j_Lib_logging___init___py_Manager_setLoggerClass_wp : w8j_Lib_logging___init___py_Manager_setLoggerClass_spec := by
  unfold w8j_Lib_logging___init___py_Manager_setLoggerClass_spec
  intros
  bytecode_wp

def w8j_Lib_logging___init___py_Manager__fixupParents_code : Code :=
{
  name := "_fixupParents"
  qualname := "Manager._fixupParents"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "\nEnsure that there are either loggers or placeholders all the way\nfrom the specified logger to the root of the logger hierarchy.\n", .str "."]
  names := #["name", "rfind", "loggerDict", "PlaceHolder", "isinstance", "Logger", "append", "root", "parent"]
  localsplusnames := #["self", "alogger", "name", "i", "rv", "substr", "obj"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 168 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 160 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 85 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 6 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 41 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_BACKWARD, arg := 174 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 65 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Manager__fixupParents_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Manager__fixupParents_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "name" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w8j_Lib_logging___init___py_Manager__fixupParents_wp : w8j_Lib_logging___init___py_Manager__fixupParents_spec := by
  unfold w8j_Lib_logging___init___py_Manager__fixupParents_spec
  intros
  bytecode_wp

def w8j_Lib_logging___init___py_Manager__clear_cache_code : Code :=
{
  name := "_clear_cache"
  qualname := "Manager._clear_cache"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "\nClear the cache for all loggers in loggerDict\nCalled when level changes are made\n"]
  names := #["_lock", "loggerDict", "values", "isinstance", "Logger", "_cache", "clear", "root"]
  localsplusnames := #["self", "logger"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[144, 65, 57, 66, 19, 5, 194, 19, 11, 66, 36, 9]
}

def w8j_Lib_logging___init___py_Manager__clear_cache_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Manager__clear_cache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt11 rt13 rt17 rt20 rt21 rt22 rt24 rt26 rt30 rt32 : Rt) (g1 sm3 sself4 sm6 sself7 call9 arg0 a12 m14 self15 call16 it18 idx19 a23 a25 m27 self28 call29 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Manager__clear_cache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "loggerDict" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "values" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) []) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call16) : RM (List Val)) (rt17) = .ok [it18, idx19] rt20) →
    (∀ e, (virtualNext e (it18) (idx19) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getAttr ctx (a23) "_cache" (rt22) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "clear" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (sm3) (rt30) = .ok none (rt30)) →
    (isFunction (sm3) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt11 rt13 rt17 rt20 rt23 rt25 rt27 rt29 rt31 rt32 rt34 rt38 rt39 rt40 rt42 rt44 rt48 rt50 : Rt) (g1 sm3 sself4 sm6 sself7 call9 arg0 a12 m14 self15 call16 it18 idx19 item21 idx22 g24 g26 call28 a33 m35 self36 call37 a41 a43 m45 self46 call47 call49 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Manager__clear_cache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "loggerDict" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "values" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) []) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call16) : RM (List Val)) (rt17) = .ok [it18, idx19] rt20) →
    (∀ e, (virtualNext e (it18) (idx19) : RM (Option (Val × Val))) (rt20) = .ok (some (item21, idx22)) rt23) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "isinstance" r = .ok g24 { r with rt := rt25 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "Logger" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g24) (rt27) = .ok none (rt27)) →
    (isFunction (g24) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [item21, g26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok true rt31) →
    (∀ ctx, om.getAttr ctx (item21) "_cache" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.getMethod ctx (a33) "clear" (rt32) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) []) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    ((rt38).pendingExc = .null) →
    (∀ e, (virtualNext e (it18) (idx22) : RM (Option (Val × Val))) (rt38) = .ok none rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.getAttr ctx (a41) "_cache" (rt40) = .ok a43 rt42) →
    (∀ ctx, om.getMethod ctx (a43) "clear" (rt42) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (methodParts (sm3) (rt48) = .ok none (rt48)) →
    (isFunction (sm3) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt48) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt11 rt13 rt17 rt20 rt23 rt25 rt27 rt29 rt31 rt32 rt33 rt35 rt37 rt41 rt43 : Rt) (g1 sm3 sself4 sm6 sself7 call9 arg0 a12 m14 self15 call16 it18 idx19 item21 idx22 g24 g26 call28 a34 a36 m38 self39 call40 call42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Manager__clear_cache_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "loggerDict" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "values" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) []) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call16) : RM (List Val)) (rt17) = .ok [it18, idx19] rt20) →
    (∀ e, (virtualNext e (it18) (idx19) : RM (Option (Val × Val))) (rt20) = .ok (some (item21, idx22)) rt23) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "isinstance" r = .ok g24 { r with rt := rt25 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "Logger" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g24) (rt27) = .ok none (rt27)) →
    (isFunction (g24) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [item21, g26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok false rt31) →
    ((rt31).pendingExc = .null) →
    (∀ e, (virtualNext e (it18) (idx22) : RM (Option (Val × Val))) (rt31) = .ok none rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (a34) "_cache" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "clear" (rt35) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) []) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (methodParts (sm3) (rt41) = .ok none (rt41)) →
    (isFunction (sm3) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Manager__clear_cache_wp : w8j_Lib_logging___init___py_Manager__clear_cache_spec := by
  unfold w8j_Lib_logging___init___py_Manager__clear_cache_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Logger_handle_code : Code :=
{
  name := "handle"
  qualname := "Logger.handle"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nCall the handlers for the specified record.\n\nThis method is used for unpickled records received from a socket, as\nwell as those created locally. Logger-level filtering is applied.\n"]
  names := #["disabled", "filter", "isinstance", "LogRecord", "callHandlers"]
  localsplusnames := #["self", "record", "maybe_record"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Logger_handle_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt11 : Rt) (arg0 a2 m6 self7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "filter" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt24 : Rt) (arg0 a2 m6 self7 arg1 call8 g12 g14 call16 m21 self22 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "filter" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "isinstance" r = .ok g12 { r with rt := rt13 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "LogRecord" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g12) (rt15) = .ok none (rt15)) →
    (isFunction (g12) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [call8, g14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok true rt19) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "callHandlers" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [call8]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt11 rt13 rt15 rt17 rt19 rt20 rt24 : Rt) (arg0 a2 m6 self7 arg1 call8 g12 g14 call16 m21 self22 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_handle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "filter" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "isinstance" r = .ok g12 { r with rt := rt13 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "LogRecord" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g12) (rt15) = .ok none (rt15)) →
    (isFunction (g12) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [call8, g14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call16) (rt17) = .ok false rt19) →
    (∀ ctx, om.getMethod ctx (arg0) "callHandlers" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [arg1]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Logger_handle_wp : w8j_Lib_logging___init___py_Logger_handle_spec := by
  unfold w8j_Lib_logging___init___py_Logger_handle_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Logger_addHandler_code : Code :=
{
  name := "addHandler"
  qualname := "Logger.addHandler"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nAdd the specified handler to this logger.\n"]
  names := #["_lock", "handlers", "append"]
  localsplusnames := #["self", "hdlr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[144, 44, 65, 6, 5, 193, 6, 11, 65, 23, 9]
}

def w8j_Lib_logging___init___py_Logger_addHandler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_addHandler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt11 rt14 rt16 : Rt) (g1 sm3 sself4 sm6 sself7 call9 arg1 arg0 a12 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_addHandler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "handlers" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (arg1) (rt11) = .ok true rt14) →
    (methodParts (sm3) (rt14) = .ok none (rt14)) →
    (isFunction (sm3) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt11 rt14 rt15 rt17 rt21 rt23 : Rt) (g1 sm3 sself4 sm6 sself7 call9 arg1 arg0 a12 a16 m18 self19 call20 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_addHandler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "handlers" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (arg1) (rt11) = .ok false rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "handlers" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "append" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [arg1]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (sm3) (rt21) = .ok none (rt21)) →
    (isFunction (sm3) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Logger_addHandler_wp : w8j_Lib_logging___init___py_Logger_addHandler_spec := by
  unfold w8j_Lib_logging___init___py_Logger_addHandler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Logger_removeHandler_code : Code :=
{
  name := "removeHandler"
  qualname := "Logger.removeHandler"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nRemove the specified handler from this logger.\n"]
  names := #["_lock", "handlers", "copy", "remove"]
  localsplusnames := #["self", "hdlr", "handlers"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[144, 65, 2, 65, 28, 5, 193, 28, 11, 65, 45, 9]
}

def w8j_Lib_logging___init___py_Logger_removeHandler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_removeHandler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt11 rt14 rt15 rt17 rt21 rt22 rt26 rt27 rt29 : Rt) (g1 sm3 sself4 sm6 sself7 call9 arg1 arg0 a12 a16 m18 self19 call20 m23 self24 call25 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_removeHandler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "handlers" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (arg1) (rt11) = .ok true rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "handlers" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "copy" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call20) "remove" (rt21) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [arg1]) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "handlers" (call20) (rt26) = .ok () rt27) →
    (methodParts (sm3) (rt27) = .ok none (rt27)) →
    (isFunction (sm3) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt11 rt14 rt16 : Rt) (g1 sm3 sself4 sm6 sself7 call9 arg1 arg0 a12 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_removeHandler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "handlers" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.contains ctx (a12) (arg1) (rt11) = .ok false rt14) →
    (methodParts (sm3) (rt14) = .ok none (rt14)) →
    (isFunction (sm3) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Logger_removeHandler_wp : w8j_Lib_logging___init___py_Logger_removeHandler_spec := by
  unfold w8j_Lib_logging___init___py_Logger_removeHandler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Logger_callHandlers_code : Code :=
{
  name := "callHandlers"
  qualname := "Logger.callHandlers"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nPass a record to all relevant handlers.\n\nLoop through all handlers for this logger and its parents in the\nlogger hierarchy. If no handler was found, output a one-off error\nmessage to sys.stderr. Stop searching up the hierarchy whenever a\nlogger with the \"propagate\" attribute set to zero is found - that\nwill be the last logger whose handlers are called.\n", .str "No handlers could be found for logger \"%s\"\n"]
  names := #["handlers", "levelno", "level", "handle", "propagate", "parent", "lastResort", "raiseExceptions", "manager", "emittedNoHandlerWarning", "sys", "stderr", "write", "name"]
  localsplusnames := #["self", "record", "c", "found", "hdlr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 112 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_BACKWARD, arg := 105 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_BACKWARD, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 180 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 98 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 68 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Logger_callHandlers_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_callHandlers_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))

theorem w8j_Lib_logging___init___py_Logger_callHandlers_wp : w8j_Lib_logging___init___py_Logger_callHandlers_spec := by
  unfold w8j_Lib_logging___init___py_Logger_callHandlers_spec
  intros
  bytecode_wp

def w8j_Lib_logging___init___py_Logger_isEnabledFor_code : Code :=
{
  name := "isEnabledFor"
  qualname := "Logger.isEnabledFor"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "\nIs this logger enabled for level 'level'?\n"]
  names := #["disabled", "_cache", "KeyError", "_lock", "manager", "disable", "getEffectiveLevel"]
  localsplusnames := #["self", "level", "is_enabled"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 125 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST_LOAD_FAST, arg := 32 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 32 }, { op := .LOAD_FAST_LOAD_FAST, arg := 16 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 172 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST_LOAD_FAST, arg := 32 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 19 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 3 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_FAST_CHECK, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[151, 18, 42, 0, 170, 25, 66, 49, 3, 193, 3, 65, 13, 66, 25, 7, 194, 16, 9, 66, 49, 3, 194, 25, 11, 66, 41, 11, 194, 36, 10, 66, 49, 3, 194, 48, 1, 66, 49, 3]
}

def w8j_Lib_logging___init___py_Logger_isEnabledFor_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_isEnabledFor_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_isEnabledFor_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 arg1 res7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_isEnabledFor_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "disabled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_cache" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (arg1) (rt5) = .ok res7 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (res7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Logger_isEnabledFor_wp : w8j_Lib_logging___init___py_Logger_isEnabledFor_spec := by
  unfold w8j_Lib_logging___init___py_Logger_isEnabledFor_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Logger_getChild_code : Code :=
{
  name := "getChild"
  qualname := "Logger.getChild"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nGet a logger which is a descendant to this one.\n\nThis is a convenience method, such that\n\nlogging.getLogger('abc').getChild('def.ghi')\n\nis the same as\n\nlogging.getLogger('abc.def.ghi')\n\nIt's useful, for example, when the parent logger is named using\n__name__ rather than a literal string.\n", .str "."]
  names := #["root", "join", "name", "manager", "getLogger"]
  localsplusnames := #["self", "suffix"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Logger_getChild_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_getChild_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "root" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt10 rt12 rt16 : Rt) (arg0 a2 m4 self5 a7 arg1 call8 a11 m13 self14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_getChild_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "root" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (a2) (arg0) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ ctx, om.getMethod ctx (.str ".") "join" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a7 rt6) →
    (methodParts (m4) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, arg1].toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple [a7, arg1].toArray) })) →
    (isFunction (m4) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, arg1].toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple [a7, arg1].toArray) })) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple [a7, arg1].toArray) }) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "manager" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "getLogger" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call8]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 : Rt) (arg0 a2 a4 m6 self7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger_getChild_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "root" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (a2) (arg0) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "manager" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "getLogger" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Logger_getChild_wp : w8j_Lib_logging___init___py_Logger_getChild_spec := by
  unfold w8j_Lib_logging___init___py_Logger_getChild_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Logger___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Logger.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "<", .str " ", .str " (", .str ")>"]
  names := #["getLevelName", "getEffectiveLevel", "__class__", "__name__", "name"]
  localsplusnames := #["self", "level"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Logger___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLevelName" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 rt15 rt16 rt19 rt21 : Rt) (g1 arg0 m4 self5 call6 call8 a11 a13 a17 : Val) (cv14 cv18 cv20 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLevelName" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "getEffectiveLevel" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "__name__" (rt10) = .ok a13 rt12) →
    (∀ ctx, om.str ctx (a13) (rt12) = .ok (.str cv14) rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.str ctx (a17) (rt16) = .ok (.str cv18) rt19) →
    (∀ ctx, om.str ctx (call8) (rt19) = .ok (.str cv20) rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.str (String.join (([Val.str "<", Val.str cv14, Val.str " ", Val.str cv18, Val.str " (", Val.str cv20, Val.str ")>"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Logger___repr___wp : w8j_Lib_logging___init___py_Logger___repr___spec := by
  unfold w8j_Lib_logging___init___py_Logger___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_Logger___reduce___code : Code :=
{
  name := "__reduce__"
  qualname := "Logger.__reduce__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.int (0), .str "logger cannot be pickled"]
  names := #["getLogger", "name", "pickle", "PicklingError"]
  localsplusnames := #["self", "pickle"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 10 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_Logger___reduce___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger___reduce___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLogger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt13 rt15 : Rt) (g1 arg0 a4 call5 mod7 m10 self11 call12 ev14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger___reduce___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLogger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (((((if pyIs (rt6) (call5) (arg0) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ ctx (fr : Frame), om.importName ctx fr "pickle" (.none) (Val.int 0) (rt6) = .ok mod7 rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod7) "PicklingError" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "logger cannot be pickled"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call12) (Val.null) (rt13) = .error (.exc ev14) rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev14)) (excFinalRt P { f with instrPtr := 47 } (ev14) (rt15))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 : Rt) (g1 arg0 a4 call5 g7 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_Logger___reduce___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getLogger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (((((if pyIs (rt6) (call5) (arg0) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "getLogger" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt8) = .ok a10 rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.ref ({ rt9 with heap := (rt9).heap.push (.tuple [a10].toArray) }).heap.size) { { { rt9 with heap := (rt9).heap.push (.tuple [a10].toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple [a10].toArray) }).heap.push (.tuple [g7, .ref (rt9).heap.size].toArray) } with pyRecursionRemaining := ({ { rt9 with heap := (rt9).heap.push (.tuple [a10].toArray) } with heap := ({ rt9 with heap := (rt9).heap.push (.tuple [a10].toArray) }).heap.push (.tuple [g7, .ref (rt9).heap.size].toArray) }).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_Logger___reduce___wp : w8j_Lib_logging___init___py_Logger___reduce___spec := by
  unfold w8j_Lib_logging___init___py_Logger___reduce___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w8j_Lib_logging___init___py_RootLogger___init___code : Code :=
{
  name := "__init__"
  qualname := "RootLogger.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "\nInitialize the logger with the name \"root\".\n", .str "root"]
  names := #["Logger", "__init__"]
  localsplusnames := #["self", "level"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w8j_Lib_logging___init___py_RootLogger___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_RootLogger___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Logger" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (g1 m4 self5 arg0 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w8j_Lib_logging___init___py_RootLogger___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Logger" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, .str "root", arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w8j_Lib_logging___init___py_RootLogger___init___wp : w8j_Lib_logging___init___py_RootLogger___init___spec := by
  unfold w8j_Lib_logging___init___py_RootLogger___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def entries : List Entry := [
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Handler-format"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Handler.format"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=e001d5d8d1a2b740)."
    source := "Lib/logging/__init__.py:Handler.format"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Handler_format_spec
    thm := some ``w8j_Lib_logging___init___py_Handler_format_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Handler-emit"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Handler.emit"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=fc76def65c832b5b)."
    source := "Lib/logging/__init__.py:Handler.emit"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Handler_emit_spec
    thm := some ``w8j_Lib_logging___init___py_Handler_emit_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Handler-handle"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Handler.handle"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 5 paths, sha256=da213be6a989c0b4)."
    source := "Lib/logging/__init__.py:Handler.handle"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Handler_handle_spec
    thm := some ``w8j_Lib_logging___init___py_Handler_handle_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Handler---repr--"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Handler.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7bd40de8c27b69d0)."
    source := "Lib/logging/__init__.py:Handler.__repr__"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Handler___repr___spec
    thm := some ``w8j_Lib_logging___init___py_Handler___repr___wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-StreamHandler---init--"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["StreamHandler.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=8dd7fff2e8f42c24)."
    source := "Lib/logging/__init__.py:StreamHandler.__init__"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_StreamHandler___init___spec
    thm := some ``w8j_Lib_logging___init___py_StreamHandler___init___wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-StreamHandler-flush"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["StreamHandler.flush"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=e5a256443708be4d)."
    source := "Lib/logging/__init__.py:StreamHandler.flush"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_StreamHandler_flush_spec
    thm := some ``w8j_Lib_logging___init___py_StreamHandler_flush_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-StreamHandler-setStream"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["StreamHandler.setStream"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=e1f23b23e8db6a4b)."
    source := "Lib/logging/__init__.py:StreamHandler.setStream"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_StreamHandler_setStream_spec
    thm := some ``w8j_Lib_logging___init___py_StreamHandler_setStream_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-FileHandler-close"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["FileHandler.close"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=e02546f9cc144b20)."
    source := "Lib/logging/__init__.py:FileHandler.close"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_FileHandler_close_spec
    thm := some ``w8j_Lib_logging___init___py_FileHandler_close_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-FileHandler-emit"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["FileHandler.emit"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 3 paths, sha256=437a2146586d1c2d)."
    source := "Lib/logging/__init__.py:FileHandler.emit"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_FileHandler_emit_spec
    thm := some ``w8j_Lib_logging___init___py_FileHandler_emit_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-FileHandler---repr--"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["FileHandler.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=0ca1f2ebdcb9732c)."
    source := "Lib/logging/__init__.py:FileHandler.__repr__"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_FileHandler___repr___spec
    thm := some ``w8j_Lib_logging___init___py_FileHandler___repr___wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-PlaceHolder-append"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["PlaceHolder.append"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=3275f97811c9ea33)."
    source := "Lib/logging/__init__.py:PlaceHolder.append"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_PlaceHolder_append_spec
    thm := some ``w8j_Lib_logging___init___py_PlaceHolder_append_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-setLoggerClass"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["setLoggerClass"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 1 paths, sha256=4c68bbe1842b5a6d)."
    source := "Lib/logging/__init__.py:setLoggerClass"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_setLoggerClass_spec
    thm := some ``w8j_Lib_logging___init___py_setLoggerClass_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Manager-setLoggerClass"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Manager.setLoggerClass"]
    statement := "Certified bytecode WP with E37 blind external spec (4/6 non-trivial mutants killed, 1 paths, sha256=fbeab06024ba3b57)."
    source := "Lib/logging/__init__.py:Manager.setLoggerClass"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Manager_setLoggerClass_spec
    thm := some ``w8j_Lib_logging___init___py_Manager_setLoggerClass_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Manager--fixupParents"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Manager._fixupParents"]
    statement := "Certified bytecode WP with E37 blind external spec (10/11 non-trivial mutants killed, 1 paths, sha256=adf7ef266b9c5ce5)."
    source := "Lib/logging/__init__.py:Manager._fixupParents"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Manager__fixupParents_spec
    thm := some ``w8j_Lib_logging___init___py_Manager__fixupParents_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Manager--clear-cache"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Manager._clear_cache"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 4 paths, sha256=d91be2ec25d24567)."
    source := "Lib/logging/__init__.py:Manager._clear_cache"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Manager__clear_cache_spec
    thm := some ``w8j_Lib_logging___init___py_Manager__clear_cache_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger-handle"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.handle"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 5 paths, sha256=7fef8f38ca6f51d1)."
    source := "Lib/logging/__init__.py:Logger.handle"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger_handle_spec
    thm := some ``w8j_Lib_logging___init___py_Logger_handle_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger-addHandler"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.addHandler"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=cbaee38c0fa1ede7)."
    source := "Lib/logging/__init__.py:Logger.addHandler"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger_addHandler_spec
    thm := some ``w8j_Lib_logging___init___py_Logger_addHandler_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger-removeHandler"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.removeHandler"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=fa7d68e692a8d01b)."
    source := "Lib/logging/__init__.py:Logger.removeHandler"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger_removeHandler_spec
    thm := some ``w8j_Lib_logging___init___py_Logger_removeHandler_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger-callHandlers"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.callHandlers"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 1 paths, sha256=bb13557eb8134b80)."
    source := "Lib/logging/__init__.py:Logger.callHandlers"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger_callHandlers_spec
    thm := some ``w8j_Lib_logging___init___py_Logger_callHandlers_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger-isEnabledFor"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.isEnabledFor"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 3 paths, sha256=2d983f01f4380ec1)."
    source := "Lib/logging/__init__.py:Logger.isEnabledFor"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger_isEnabledFor_spec
    thm := some ``w8j_Lib_logging___init___py_Logger_isEnabledFor_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger-getChild"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.getChild"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=99788b0e2bc53fe6)."
    source := "Lib/logging/__init__.py:Logger.getChild"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger_getChild_spec
    thm := some ``w8j_Lib_logging___init___py_Logger_getChild_wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger---repr--"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=6c9285a3b153186d)."
    source := "Lib/logging/__init__.py:Logger.__repr__"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger___repr___spec
    thm := some ``w8j_Lib_logging___init___py_Logger___repr___wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-Logger---reduce--"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["Logger.__reduce__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=26ec7bea1708b16d)."
    source := "Lib/logging/__init__.py:Logger.__reduce__"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_Logger___reduce___spec
    thm := some ``w8j_Lib_logging___init___py_Logger___reduce___wp },
  { id := "bytecode-wp-w8j-Lib-logging---init---py-RootLogger---init--"
    pyFile := "Lib/logging/__init__.py"
    pyFns := ["RootLogger.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=2311fcd265e46f17)."
    source := "Lib/logging/__init__.py:RootLogger.__init__"
    status := .proven
    prop := ``w8j_Lib_logging___init___py_RootLogger___init___spec
    thm := some ``w8j_Lib_logging___init___py_RootLogger___init___wp }
]

end PyLean.Bytecode.Wave8j
