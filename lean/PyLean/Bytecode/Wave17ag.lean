import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17ag): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17ag

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17ag_Lib_multiprocessing_util_py__exit_function_code : Code :=
{
  name := "_exit_function"
  qualname := "_exit_function"
  flags := 3
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.bool true, .str "process shutting down", .str "running all \"atexit\" finalizers with priority >= 0", .str "calling terminate() for daemon %s", .str "calling join() for process %s", .str "running the remaining \"atexit\" finalizers"]
  names := #["_exiting", "daemon", "name", "_popen", "terminate", "join"]
  localsplusnames := #["info", "debug", "_run_finalizers", "active_children", "current_process", "p"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 183 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_GLOBAL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 131 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 68 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 70 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_multiprocessing_util_py__exit_function_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt17 : Rt) (g1 arg0 call6 arg1 call8 arg2 call10 arg4 call12 call14 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ((dictSetStr f.globals "_exiting" (.bool true) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (arg0) (rt5) = .ok none (rt5)) →
    (isFunction (arg0) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "process shutting down"]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (arg1) (rt7) = .ok none (rt7)) →
    (isFunction (arg1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running all \"atexit\" finalizers with priority >= 0"]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (arg2) (rt9) = .ok none (rt9)) →
    (isFunction (arg2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [Val.int 0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (arg4) (rt11) = .ok none (rt11)) →
    (isFunction (arg4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (call12 = .none) →
    (methodParts (arg1) (rt13) = .ok none (rt13)) →
    (isFunction (arg1) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running the remaining \"atexit\" finalizers"]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (arg2) (rt15) = .ok none (rt15)) →
    (isFunction (arg2) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) []) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt18 rt19 rt21 rt24 rt25 rt27 rt29 : Rt) (g1 arg0 call6 arg1 call8 arg2 call10 arg4 call12 arg3 call14 it16 idx17 call20 it22 idx23 call26 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ((dictSetStr f.globals "_exiting" (.bool true) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (arg0) (rt5) = .ok none (rt5)) →
    (isFunction (arg0) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "process shutting down"]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (arg1) (rt7) = .ok none (rt7)) →
    (isFunction (arg1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running all \"atexit\" finalizers with priority >= 0"]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (arg2) (rt9) = .ok none (rt9)) →
    (isFunction (arg2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [Val.int 0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (arg4) (rt11) = .ok none (rt11)) →
    (isFunction (arg4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (call12 ≠ .none) →
    (methodParts (arg3) (rt13) = .ok none (rt13)) →
    (isFunction (arg3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call14) : RM (List Val)) (rt15) = .ok [it16, idx17] rt18) →
    (∀ e, (virtualNext e (it16) (idx17) : RM (Option (Val × Val))) (rt18) = .ok none rt19) →
    (methodParts (arg3) (rt19) = .ok none (rt19)) →
    (isFunction (arg3) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call20) : RM (List Val)) (rt21) = .ok [it22, idx23] rt24) →
    (∀ e, (virtualNext e (it22) (idx23) : RM (Option (Val × Val))) (rt24) = .ok none rt25) →
    (methodParts (arg1) (rt25) = .ok none (rt25)) →
    (isFunction (arg1) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running the remaining \"atexit\" finalizers"]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (arg2) (rt27) = .ok none (rt27)) →
    (isFunction (arg2) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) []) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt18 rt19 rt21 rt24 rt27 rt28 rt31 rt32 rt36 rt37 rt39 rt41 : Rt) (g1 arg0 call6 arg1 call8 arg2 call10 arg4 call12 arg3 call14 it16 idx17 call20 it22 idx23 item25 idx26 a29 call30 m33 self34 call35 call38 call40 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ((dictSetStr f.globals "_exiting" (.bool true) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (arg0) (rt5) = .ok none (rt5)) →
    (isFunction (arg0) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "process shutting down"]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (arg1) (rt7) = .ok none (rt7)) →
    (isFunction (arg1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running all \"atexit\" finalizers with priority >= 0"]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (arg2) (rt9) = .ok none (rt9)) →
    (isFunction (arg2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [Val.int 0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (arg4) (rt11) = .ok none (rt11)) →
    (isFunction (arg4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (call12 ≠ .none) →
    (methodParts (arg3) (rt13) = .ok none (rt13)) →
    (isFunction (arg3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call14) : RM (List Val)) (rt15) = .ok [it16, idx17] rt18) →
    (∀ e, (virtualNext e (it16) (idx17) : RM (Option (Val × Val))) (rt18) = .ok none rt19) →
    (methodParts (arg3) (rt19) = .ok none (rt19)) →
    (isFunction (arg3) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call20) : RM (List Val)) (rt21) = .ok [it22, idx23] rt24) →
    (∀ e, (virtualNext e (it22) (idx23) : RM (Option (Val × Val))) (rt24) = .ok (some (item25, idx26)) rt27) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item25) "name" (rt27) = .ok a29 rt28) →
    (methodParts (arg0) (rt28) = .ok none (rt28)) →
    (isFunction (arg0) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "calling join() for process %s", a29]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (item25) "join" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ((rt36).pendingExc = .null) →
    (∀ e, (virtualNext e (it22) (idx26) : RM (Option (Val × Val))) (rt36) = .ok none rt37) →
    (methodParts (arg1) (rt37) = .ok none (rt37)) →
    (isFunction (arg1) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running the remaining \"atexit\" finalizers"]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (methodParts (arg2) (rt39) = .ok none (rt39)) →
    (isFunction (arg2) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) []) [] (rt39) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 65) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt18 rt21 rt22 rt25 rt26 rt29 rt30 rt32 rt36 rt37 rt39 rt42 rt43 rt45 rt47 : Rt) (g1 arg0 call6 arg1 call8 arg2 call10 arg4 call12 arg3 call14 it16 idx17 item19 idx20 a23 a27 call28 a31 m33 self34 call35 call38 it40 idx41 call44 call46 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ((dictSetStr f.globals "_exiting" (.bool true) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (arg0) (rt5) = .ok none (rt5)) →
    (isFunction (arg0) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "process shutting down"]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (arg1) (rt7) = .ok none (rt7)) →
    (isFunction (arg1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running all \"atexit\" finalizers with priority >= 0"]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (arg2) (rt9) = .ok none (rt9)) →
    (isFunction (arg2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [Val.int 0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (arg4) (rt11) = .ok none (rt11)) →
    (isFunction (arg4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (call12 ≠ .none) →
    (methodParts (arg3) (rt13) = .ok none (rt13)) →
    (isFunction (arg3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call14) : RM (List Val)) (rt15) = .ok [it16, idx17] rt18) →
    (∀ e, (virtualNext e (it16) (idx17) : RM (Option (Val × Val))) (rt18) = .ok (some (item19, idx20)) rt21) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item19) "daemon" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (item19) "name" (rt25) = .ok a27 rt26) →
    (methodParts (arg0) (rt26) = .ok none (rt26)) →
    (isFunction (arg0) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "calling terminate() for daemon %s", a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (item19) "_popen" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "terminate" (rt30) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ((rt36).pendingExc = .null) →
    (∀ e, (virtualNext e (it16) (idx20) : RM (Option (Val × Val))) (rt36) = .ok none rt37) →
    (methodParts (arg3) (rt37) = .ok none (rt37)) →
    (isFunction (arg3) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call38) : RM (List Val)) (rt39) = .ok [it40, idx41] rt42) →
    (∀ e, (virtualNext e (it40) (idx41) : RM (Option (Val × Val))) (rt42) = .ok none rt43) →
    (methodParts (arg1) (rt43) = .ok none (rt43)) →
    (isFunction (arg1) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running the remaining \"atexit\" finalizers"]) [] (rt43) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (methodParts (arg2) (rt45) = .ok none (rt45)) →
    (isFunction (arg2) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) []) [] (rt45) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 70) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt18 rt21 rt22 rt25 rt26 rt28 rt31 rt32 rt34 rt36 : Rt) (g1 arg0 call6 arg1 call8 arg2 call10 arg4 call12 arg3 call14 it16 idx17 item19 idx20 a23 call27 it29 idx30 call33 call35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ((dictSetStr f.globals "_exiting" (.bool true) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (arg0) (rt5) = .ok none (rt5)) →
    (isFunction (arg0) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "process shutting down"]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (arg1) (rt7) = .ok none (rt7)) →
    (isFunction (arg1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running all \"atexit\" finalizers with priority >= 0"]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (arg2) (rt9) = .ok none (rt9)) →
    (isFunction (arg2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [Val.int 0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (arg4) (rt11) = .ok none (rt11)) →
    (isFunction (arg4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (call12 ≠ .none) →
    (methodParts (arg3) (rt13) = .ok none (rt13)) →
    (isFunction (arg3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call14) : RM (List Val)) (rt15) = .ok [it16, idx17] rt18) →
    (∀ e, (virtualNext e (it16) (idx17) : RM (Option (Val × Val))) (rt18) = .ok (some (item19, idx20)) rt21) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item19) "daemon" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    ((rt25).pendingExc = .null) →
    (∀ e, (virtualNext e (it16) (idx20) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    (methodParts (arg3) (rt26) = .ok none (rt26)) →
    (isFunction (arg3) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call27) : RM (List Val)) (rt28) = .ok [it29, idx30] rt31) →
    (∀ e, (virtualNext e (it29) (idx30) : RM (Option (Val × Val))) (rt31) = .ok none rt32) →
    (methodParts (arg1) (rt32) = .ok none (rt32)) →
    (isFunction (arg1) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running the remaining \"atexit\" finalizers"]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (methodParts (arg2) (rt34) = .ok none (rt34)) →
    (isFunction (arg2) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) []) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt18 rt21 rt22 rt25 rt26 rt29 rt30 rt32 rt36 rt37 rt39 rt42 rt45 rt46 rt49 rt50 rt54 rt55 rt57 rt59 : Rt) (g1 arg0 call6 arg1 call8 arg2 call10 arg4 call12 arg3 call14 it16 idx17 item19 idx20 a23 a27 call28 a31 m33 self34 call35 call38 it40 idx41 item43 idx44 a47 call48 m51 self52 call53 call56 call58 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ((dictSetStr f.globals "_exiting" (.bool true) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (arg0) (rt5) = .ok none (rt5)) →
    (isFunction (arg0) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "process shutting down"]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (arg1) (rt7) = .ok none (rt7)) →
    (isFunction (arg1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running all \"atexit\" finalizers with priority >= 0"]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (arg2) (rt9) = .ok none (rt9)) →
    (isFunction (arg2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [Val.int 0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (arg4) (rt11) = .ok none (rt11)) →
    (isFunction (arg4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (call12 ≠ .none) →
    (methodParts (arg3) (rt13) = .ok none (rt13)) →
    (isFunction (arg3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call14) : RM (List Val)) (rt15) = .ok [it16, idx17] rt18) →
    (∀ e, (virtualNext e (it16) (idx17) : RM (Option (Val × Val))) (rt18) = .ok (some (item19, idx20)) rt21) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item19) "daemon" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (item19) "name" (rt25) = .ok a27 rt26) →
    (methodParts (arg0) (rt26) = .ok none (rt26)) →
    (isFunction (arg0) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "calling terminate() for daemon %s", a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (item19) "_popen" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "terminate" (rt30) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ((rt36).pendingExc = .null) →
    (∀ e, (virtualNext e (it16) (idx20) : RM (Option (Val × Val))) (rt36) = .ok none rt37) →
    (methodParts (arg3) (rt37) = .ok none (rt37)) →
    (isFunction (arg3) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call38) : RM (List Val)) (rt39) = .ok [it40, idx41] rt42) →
    (∀ e, (virtualNext e (it40) (idx41) : RM (Option (Val × Val))) (rt42) = .ok (some (item43, idx44)) rt45) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item43) "name" (rt45) = .ok a47 rt46) →
    (methodParts (arg0) (rt46) = .ok none (rt46)) →
    (isFunction (arg0) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "calling join() for process %s", a47]) [] (rt46) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (item43) "join" (rt49) = .ok (m51, self52) rt50) →
    (methodParts (m51) (rt50) = .ok none (rt50)) →
    (isFunction (m51) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m51) (withSelf (self52) []) [] (rt50) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    ((rt54).pendingExc = .null) →
    (∀ e, (virtualNext e (it40) (idx44) : RM (Option (Val × Val))) (rt54) = .ok none rt55) →
    (methodParts (arg1) (rt55) = .ok none (rt55)) →
    (isFunction (arg1) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running the remaining \"atexit\" finalizers"]) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (methodParts (arg2) (rt57) = .ok none (rt57)) →
    (isFunction (arg2) (rt57) = .ok false (rt57)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) []) [] (rt57) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 84) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 rt18 rt21 rt22 rt25 rt26 rt28 rt31 rt34 rt35 rt38 rt39 rt43 rt44 rt46 rt48 : Rt) (g1 arg0 call6 arg1 call8 arg2 call10 arg4 call12 arg3 call14 it16 idx17 item19 idx20 a23 call27 it29 idx30 item32 idx33 a36 call37 m40 self41 call42 call45 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__exit_function_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_exiting" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (g1) (rt2) = .ok false rt4) →
    ((dictSetStr f.globals "_exiting" (.bool true) : RM Unit) (rt4) = .ok () rt5) →
    (methodParts (arg0) (rt5) = .ok none (rt5)) →
    (isFunction (arg0) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "process shutting down"]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (arg1) (rt7) = .ok none (rt7)) →
    (isFunction (arg1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running all \"atexit\" finalizers with priority >= 0"]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (arg2) (rt9) = .ok none (rt9)) →
    (isFunction (arg2) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) [Val.int 0]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (arg4) (rt11) = .ok none (rt11)) →
    (isFunction (arg4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (call12 ≠ .none) →
    (methodParts (arg3) (rt13) = .ok none (rt13)) →
    (isFunction (arg3) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call14) : RM (List Val)) (rt15) = .ok [it16, idx17] rt18) →
    (∀ e, (virtualNext e (it16) (idx17) : RM (Option (Val × Val))) (rt18) = .ok (some (item19, idx20)) rt21) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item19) "daemon" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    ((rt25).pendingExc = .null) →
    (∀ e, (virtualNext e (it16) (idx20) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    (methodParts (arg3) (rt26) = .ok none (rt26)) →
    (isFunction (arg3) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (arg3) (withSelf (.null) []) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call27) : RM (List Val)) (rt28) = .ok [it29, idx30] rt31) →
    (∀ e, (virtualNext e (it29) (idx30) : RM (Option (Val × Val))) (rt31) = .ok (some (item32, idx33)) rt34) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item32) "name" (rt34) = .ok a36 rt35) →
    (methodParts (arg0) (rt35) = .ok none (rt35)) →
    (isFunction (arg0) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [.str "calling join() for process %s", a36]) [] (rt35) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (item32) "join" (rt38) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) []) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    ((rt43).pendingExc = .null) →
    (∀ e, (virtualNext e (it29) (idx33) : RM (Option (Val × Val))) (rt43) = .ok none rt44) →
    (methodParts (arg1) (rt44) = .ok none (rt44)) →
    (isFunction (arg1) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str "running the remaining \"atexit\" finalizers"]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (methodParts (arg2) (rt46) = .ok none (rt46)) →
    (isFunction (arg2) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (arg2) (withSelf (.null) []) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 73) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 })

theorem w17ag_Lib_multiprocessing_util_py__exit_function_wp : w17ag_Lib_multiprocessing_util_py__exit_function_spec := by
  unfold w17ag_Lib_multiprocessing_util_py__exit_function_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_multiprocessing_util_py__close_stdin_code (k_2 : Val) : Code :=
{
  name := "_close_stdin"
  qualname := "_close_stdin"
  flags := 3
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .str "utf-8", k_2]
  names := #["sys", "stdin", "close", "OSError", "ValueError", "os", "open", "devnull", "O_RDONLY"]
  localsplusnames := #["fd"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 97 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[151, 30, 66, 3, 0, 182, 51, 66, 54, 0, 193, 42, 23, 66, 26, 0, 194, 3, 17, 66, 23, 3, 194, 22, 1, 66, 23, 3, 194, 26, 25, 66, 51, 3, 194, 51, 3, 66, 54, 0, 194, 54, 17, 67, 11, 3, 195, 10, 1, 67, 11, 3]
}

def w17ag_Lib_multiprocessing_util_py__close_stdin_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__close_stdin_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 : Rt) (k_2 g1 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__close_stdin_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stdin" (rt2) = .ok a4 rt3) →
    (a4 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt13 rt15 rt16 rt19 rt20 rt23 rt24 rt27 rt29 rt32 rt34 rt35 : Rt) (k_2 g1 a4 g5 a8 m10 self11 call12 g14 a17 g18 a21 g22 a25 call26 g28 callkw31 g33 : Val) (kw30 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_multiprocessing_util_py__close_stdin_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stdin" (rt2) = .ok a4 rt3) →
    (a4 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "sys" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "stdin" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "close" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "os" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "open" (rt15) = .ok a17 rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "os" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (g18) "devnull" (rt19) = .ok a21 rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "os" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (g22) "O_RDONLY" (rt23) = .ok a25 rt24) →
    (methodParts (a17) (rt24) = .ok none (rt24)) →
    (isFunction (a17) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (a17) (withSelf (.null) [a21, a25]) [] (rt24) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "open" r = .ok g28 { r with rt := rt29 }) →
    (kwNames (k_2) (rt29) = .ok kw30 (rt29)) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [call26, .str "utf-8", .bool false]) kw30 (rt29) = .ok callkw31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "sys" r = .ok g33 { r with rt := rt34 }) →
    (∀ ctx, om.setAttr ctx (g33) "stdin" (callkw31) (rt34) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 })

theorem w17ag_Lib_multiprocessing_util_py__close_stdin_wp : w17ag_Lib_multiprocessing_util_py__close_stdin_spec := by
  unfold w17ag_Lib_multiprocessing_util_py__close_stdin_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_HelpFormatter___init___code : Code :=
{
  name := "__init__"
  qualname := "HelpFormatter.__init__"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.none, .str "COLUMNS", .str "%default", .str "%s %s", .str "%s=%s"]
  names := #["parser", "indent_increment", "int", "os", "environ", "KeyError", "ValueError", "width", "min", "max", "help_position", "max_help_position", "current_indent", "level", "help_width", "short_first", "default_tag", "option_strings", "_short_opt_fmt", "_long_opt_fmt"]
  localsplusnames := #["self", "indent_increment", "max_help_position", "width", "short_first"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 20 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 80 }, { op := .STORE_FAST, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 141 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[148, 32, 66, 44, 0, 194, 44, 19, 67, 2, 3, 195, 1, 1, 67, 2, 3]
}

def w17ag_Lib_optparse_py_HelpFormatter___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_HelpFormatter___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "parser" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt6 rt7 rt10 rt12 rt14 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt28 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt37 rt38 rt39 rt40 : Rt) (arg0 arg1 arg3 g3 g5 a8 res9 call11 res13 g16 arg2 g18 res20 res22 call24 call26 arg4 mp35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_HelpFormatter___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "parser" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "indent_increment" (arg1) (rt1) = .ok () rt2) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "os" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "environ" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.binaryOp ctx 26 (a8) (.str "COLUMNS") (rt7) = .ok res9 rt10) →
    (methodParts (g3) (rt10) = .ok none (rt10)) →
    (isFunction (g3) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [res9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 23 (call11) (Val.int 2) (rt12) = .ok res13 rt14) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "width" (res13) (rt14) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "min" r = .ok g16 { r with rt := rt17 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "max" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.binaryOp ctx 10 (res13) (Val.int 20) (rt19) = .ok res20 rt21) →
    (∀ ctx, om.binaryOp ctx 5 (arg1) (Val.int 2) (rt21) = .ok res22 rt23) →
    (methodParts (g18) (rt23) = .ok none (rt23)) →
    (isFunction (g18) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [res20, res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (g16) (rt25) = .ok none (rt25)) →
    (isFunction (g16) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [arg2, call24]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "help_position" (call26) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "max_help_position" (call26) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "current_indent" (Val.int 0) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "level" (Val.int 0) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "help_width" (.none) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "short_first" (arg4) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "default_tag" (.str "%default") (rt33) = .ok () rt34) →
    (mkDict (rt34) = .ok mp35 rt36) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp35) : RM Unit) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "option_strings" (mp35) (rt37) = .ok () rt38) →
    (∀ ctx, om.setAttr ctx (arg0) "_short_opt_fmt" (.str "%s %s") (rt38) = .ok () rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_long_opt_fmt" (.str "%s=%s") (rt39) = .ok () rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 65) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt24 rt25 rt26 rt27 rt28 : Rt) (arg0 arg1 arg3 g4 arg2 g6 res8 res10 call12 call14 arg4 mp23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_HelpFormatter___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "parser" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "indent_increment" (arg1) (rt1) = .ok () rt2) →
    (arg3 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "width" (arg3) (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "min" r = .ok g4 { r with rt := rt5 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "max" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.binaryOp ctx 10 (arg3) (Val.int 20) (rt7) = .ok res8 rt9) →
    (∀ ctx, om.binaryOp ctx 5 (arg1) (Val.int 2) (rt9) = .ok res10 rt11) →
    (methodParts (g6) (rt11) = .ok none (rt11)) →
    (isFunction (g6) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [res8, res10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (g4) (rt13) = .ok none (rt13)) →
    (isFunction (g4) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [arg2, call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "help_position" (call14) (rt15) = .ok () rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "max_help_position" (call14) (rt16) = .ok () rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "current_indent" (Val.int 0) (rt17) = .ok () rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "level" (Val.int 0) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "help_width" (.none) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "short_first" (arg4) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "default_tag" (.str "%default") (rt21) = .ok () rt22) →
    (mkDict (rt22) = .ok mp23 rt24) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp23) : RM Unit) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "option_strings" (mp23) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_short_opt_fmt" (.str "%s %s") (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_long_opt_fmt" (.str "%s=%s") (rt27) = .ok () rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_HelpFormatter___init___wp : w17ag_Lib_optparse_py_HelpFormatter___init___spec := by
  unfold w17ag_Lib_optparse_py_HelpFormatter___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_code : Code :=
{
  name := "format_heading"
  qualname := "TitledHelpFormatter.format_heading"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "\n", .str "=-"]
  names := #["level", "len"]
  localsplusnames := #["self", "heading"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.str ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 rt14 : Rt) (arg1 arg0 a4 res5 g7 call9 res11 : Val) (cv1 cv13 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.str ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (.str cv1) rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "level" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (.str "=-") (a4) (rt3) = .ok res5 rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "len" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 5 (res5) (call9) (rt10) = .ok res11 rt12) →
    (∀ ctx, om.str ctx (res11) (rt12) = .ok (.str cv13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.str (String.join (([Val.str cv1, Val.str "\n", Val.str cv13, Val.str "\n"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_wp : w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_spec := by
  unfold w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_Option__set_opt_strings_code (k_4 : Val) : Code :=
{
  name := "_set_opt_strings"
  qualname := "Option._set_opt_strings"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.int (2), .str "invalid option string %r: must be at least two characters long", .str "-", .str "invalid short option string %r: must be of the form -x, (x any non-dash char)", k_4, .str "--", .str "invalid long option string %r: must start with --, followed by non-dash"]
  names := #["len", "OptionError", "_short_opts", "append", "_long_opts"]
  localsplusnames := #["self", "opts", "opt"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 204 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 77 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 130 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 206 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_Option__set_opt_strings_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__set_opt_strings_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (k_4 arg1 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__set_opt_strings_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_Option__set_opt_strings_wp : w17ag_Lib_optparse_py_Option__set_opt_strings_spec := by
  unfold w17ag_Lib_optparse_py_Option__set_opt_strings_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_Option__set_attrs_code : Code :=
{
  name := "_set_attrs"
  qualname := "Option._set_attrs"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "default", .str "invalid keyword arguments: %s", .str ", "]
  names := #["ATTRS", "setattr", "NO_DEFAULT", "sorted", "keys", "OptionError", "join"]
  localsplusnames := #["self", "attrs", "attr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 68 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .JUMP_BACKWARD, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 70 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_Option__set_attrs_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__set_attrs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "ATTRS" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt10 rt11 rt15 rt17 rt19 rt20 rt24 rt26 rt28 rt30 : Rt) (arg0 a2 it3 idx4 arg1 g9 m12 self13 call14 call16 g18 m21 self22 call23 res25 call27 ev29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__set_attrs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "ATTRS" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    (∀ ctx, om.isTrue ctx (arg1) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "sorted" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getMethod ctx (arg1) "keys" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g9) (rt15) = .ok none (rt15)) →
    (isFunction (g9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "OptionError" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getMethod ctx (.str ", ") "join" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [call16]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "invalid keyword arguments: %s") (call23) (rt24) = .ok res25 rt26) →
    (methodParts (g18) (rt26) = .ok none (rt26)) →
    (isFunction (g18) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [res25, arg0]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call27) (Val.null) (rt28) = .error (.exc ev29) rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .error (.exc (ev29)) (excFinalRt P { f with instrPtr := 153 } (ev29) (rt30))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 : Rt) (arg0 a2 it3 idx4 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__set_attrs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "ATTRS" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    (∀ ctx, om.isTrue ctx (arg1) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt18 rt20 rt22 rt23 rt27 rt29 rt31 rt32 rt36 rt38 rt40 rt42 : Rt) (arg0 a2 it3 idx4 item6 idx7 arg1 g11 res13 call15 g21 m24 self25 call26 call28 g30 m33 self34 call35 res37 call39 ev41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__set_attrs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "ATTRS" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (2 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg1) (item6) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "setattr" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (item6) (rt12) = .ok res13 rt14) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0, item6, res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.delItem ctx (arg1) (item6) (rt16) = .ok () rt17) →
    ((rt17).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    (∀ ctx, om.isTrue ctx (arg1) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "sorted" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getMethod ctx (arg1) "keys" (rt22) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (g21) (rt27) = .ok none (rt27)) →
    (isFunction (g21) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "OptionError" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getMethod ctx (.str ", ") "join" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [call28]) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "invalid keyword arguments: %s") (call35) (rt36) = .ok res37 rt38) →
    (methodParts (g30) (rt38) = .ok none (rt38)) →
    (isFunction (g30) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [res37, arg0]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call39) (Val.null) (rt40) = .error (.exc ev41) rt42) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .error (.exc (ev41)) (excFinalRt P { f with instrPtr := 153 } (ev41) (rt42))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt10 rt12 rt14 rt16 rt17 rt18 rt20 : Rt) (arg0 a2 it3 idx4 item6 idx7 arg1 g11 res13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__set_attrs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "ATTRS" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok (some (item6, idx7)) rt8) →
    (2 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg1) (item6) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "setattr" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (item6) (rt12) = .ok res13 rt14) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0, item6, res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.delItem ctx (arg1) (item6) (rt16) = .ok () rt17) →
    ((rt17).pendingExc = .null) →
    (∀ e, (virtualNext e (it3) (idx7) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    (∀ ctx, om.isTrue ctx (arg1) (rt18) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_Option__set_attrs_wp : w17ag_Lib_optparse_py_Option__set_attrs_spec := by
  unfold w17ag_Lib_optparse_py_Option__set_attrs_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_Option__check_dest_code (k_1 : Val) : Code :=
{
  name := "_check_dest"
  qualname := "Option._check_dest"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, k_1, .str "-", .str "_"]
  names := #["action", "STORE_ACTIONS", "type", "dest", "_long_opts", "replace", "_short_opts"]
  localsplusnames := #["self", "takes_value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IS_OP, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 111 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 101 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_Option__check_dest_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 : Rt) (k_1 arg0 a2 a4 a10 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok true rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt8) = .ok a10 rt9) →
    (a10 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 : Rt) (k_1 arg0 a2 a4 a10 a12 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "type" (rt8) = .ok a10 rt9) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt9) = .ok a12 rt11) →
    (a12 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt12 : Rt) (k_1 arg0 a2 a4 a10 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok true rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt9) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 : Rt) (k_1 arg0 a2 a4 a10 a12 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "type" (rt8) = .ok a10 rt9) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt9) = .ok a12 rt11) →
    (a12 = .none) →
    (∀ ctx, om.isTrue ctx (.bool (((if pyIs (rt9) (a10) (.none) then 1 else 0) ^^^ 1) != 0)) (rt11) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt22 rt23 rt27 rt28 : Rt) (k_1 arg0 a2 a4 a10 a14 a18 res19 res21 m24 self25 call26 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok true rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt9) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_long_opts" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_long_opts" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 26 (a18) (Val.int 0) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.binaryOp ctx 26 (res19) (k_1) (rt20) = .ok res21 rt22) →
    (∀ ctx, om.getMethod ctx (res21) "replace" (rt22) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [.str "-", .str "_"]) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "dest" (call26) (rt27) = .ok () rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt12 rt13 rt16 rt17 rt20 rt22 rt23 : Rt) (k_1 arg0 a2 a4 a10 a14 a18 res19 res21 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok true rt8) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt9) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_long_opts" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_short_opts" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 26 (a18) (Val.int 0) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.binaryOp ctx 26 (res19) (Val.int 1) (rt20) = .ok res21 rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "dest" (res21) (rt22) = .ok () rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt15 rt18 rt19 rt22 rt24 rt25 rt29 rt30 : Rt) (k_1 arg0 a2 a4 a10 a12 a16 a20 res21 res23 m26 self27 call28 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "type" (rt8) = .ok a10 rt9) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt9) = .ok a12 rt11) →
    (a12 = .none) →
    (∀ ctx, om.isTrue ctx (.bool (((if pyIs (rt9) (a10) (.none) then 1 else 0) ^^^ 1) != 0)) (rt11) = .ok true rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_long_opts" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_long_opts" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (Val.int 0) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.binaryOp ctx 26 (res21) (k_1) (rt22) = .ok res23 rt24) →
    (∀ ctx, om.getMethod ctx (res23) "replace" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.str "-", .str "_"]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "dest" (call28) (rt29) = .ok () rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt15 rt18 rt19 rt22 rt24 rt25 : Rt) (k_1 arg0 a2 a4 a10 a12 a16 a20 res21 res23 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Option__check_dest_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "action" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "STORE_ACTIONS" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (a2) (rt3) = .ok in5 rt6) →
    (∀ ctx, om.isTrue ctx (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "type" (rt8) = .ok a10 rt9) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "dest" (rt9) = .ok a12 rt11) →
    (a12 = .none) →
    (∀ ctx, om.isTrue ctx (.bool (((if pyIs (rt9) (a10) (.none) then 1 else 0) ^^^ 1) != 0)) (rt11) = .ok true rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_long_opts" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_short_opts" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (a20) (Val.int 0) (rt19) = .ok res21 rt22) →
    (∀ ctx, om.binaryOp ctx 26 (res21) (Val.int 1) (rt22) = .ok res23 rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "dest" (res23) (rt24) = .ok () rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_Option__check_dest_wp : w17ag_Lib_optparse_py_Option__check_dest_spec := by
  unfold w17ag_Lib_optparse_py_Option__check_dest_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_Values___init___code : Code :=
{
  name := "__init__"
  qualname := "Values.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none]
  names := #["items", "setattr"]
  localsplusnames := #["self", "defaults", "attr", "val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_Values___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt11 : Rt) (arg1 m4 self5 call6 it8 idx9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg1) "items" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt13 rt16 rt18 rt20 rt21 : Rt) (arg1 m4 self5 call6 it8 idx9 item11 idx12 u14 u15 g17 arg0 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg1) "items" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (∀ ctx, (unpackIterable om ctx (item11) 2 none : RM (List Val)) (rt13) = .ok [u14, u15] rt16) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "setattr" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg0, u14, u15]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ((rt20).pendingExc = .null) →
    (∀ e, (virtualNext e (it8) (idx12) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_Values___init___wp : w17ag_Lib_optparse_py_Values___init___spec := by
  unfold w17ag_Lib_optparse_py_Values___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_Values___eq___code : Code :=
{
  name := "__eq__"
  qualname := "Values.__eq__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["isinstance", "Values", "__dict__", "dict", "NotImplemented"]
  localsplusnames := #["self", "other"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_Values___eq___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___eq___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt14 : Rt) (g1 arg1 g3 call5 arg0 a10 a12 cmp13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___eq___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Values" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg1) "__dict__" (rt9) = .ok a12 rt11) →
    (∀ ctx, evalCompareOp om ctx 72 (a10) (a12) (rt11) = .ok cmp13 rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (cmp13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt20 : Rt) (g1 arg1 g3 call5 g9 g11 call13 arg0 a18 cmp19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___eq___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Values" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "dict" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt16) = .ok a18 rt17) →
    (∀ ctx, evalCompareOp om ctx 72 (a18) (arg1) (rt17) = .ok cmp19 rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (cmp19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg1 g3 call5 g9 g11 call13 g17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values___eq___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Values" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "dict" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "NotImplemented" r = .ok g17 { r with rt := rt18 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (g17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_Values___eq___wp : w17ag_Lib_optparse_py_Values___eq___spec := by
  unfold w17ag_Lib_optparse_py_Values___eq___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_Values__update_careful_code : Code :=
{
  name := "_update_careful"
  qualname := "Values._update_careful"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "\nUpdate the option values from an arbitrary dictionary, but only\nuse keys from dict that already have a corresponding attribute\nin self.  Any keys in dict without a corresponding attribute\nare silently ignored.\n"]
  names := #["dir", "setattr"]
  localsplusnames := #["self", "dict", "attr", "dval"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_Values__update_careful_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values__update_careful_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt8 : Rt) (g1 arg0 call3 it5 idx6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values__update_careful_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok none rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt10 rt12 rt13 : Rt) (g1 arg0 call3 it5 idx6 item8 idx9 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values__update_careful_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (2 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg1) (item8) (rt10) = .ok false rt12) →
    ((rt12).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt12) = .ok none rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt10 rt12 rt14 rt15 : Rt) (g1 arg0 call3 it5 idx6 item8 idx9 arg1 res13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values__update_careful_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (2 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg1) (item8) (rt10) = .ok true rt12) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (item8) (rt12) = .ok res13 rt14) →
    (3 < f.fast.size) →
    (res13 = .none) →
    ((rt14).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt10 rt12 rt14 rt16 rt18 rt19 : Rt) (g1 arg0 call3 it5 idx6 item8 idx9 arg1 res13 g15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values__update_careful_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (2 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg1) (item8) (rt10) = .ok true rt12) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (item8) (rt12) = .ok res13 rt14) →
    (3 < f.fast.size) →
    (res13 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "setattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0, item8, res13]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ((rt18).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt18) = .ok none rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_Values__update_careful_wp : w17ag_Lib_optparse_py_Values__update_careful_spec := by
  unfold w17ag_Lib_optparse_py_Values__update_careful_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_Values_read_file_code : Code :=
{
  name := "read_file"
  qualname := "Values.read_file"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["exec", "open", "read", "_update"]
  localsplusnames := #["self", "filename", "mode", "vars"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_Values_read_file_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (mp1 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values_read_file_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "exec" r = .error (.exc ev4) { r with rt := rt5 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt10 rt14 rt16 rt17 rt21 : Rt) (mp1 g4 g6 arg1 call8 m11 self12 call13 call15 arg0 m18 self19 arg2 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_Values_read_file_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "exec" r = .ok g4 { r with rt := rt5 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "open" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (g6) (rt7) = .ok none (rt7)) →
    (isFunction (g6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg1]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call8) "read" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (g4) (rt14) = .ok none (rt14)) →
    (isFunction (g4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [call13, mp1]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_update" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [mp1, arg2]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_Values_read_file_wp : w17ag_Lib_optparse_py_Values_read_file_spec := by
  unfold w17ag_Lib_optparse_py_Values_read_file_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionContainer_format_option_help_code : Code :=
{
  name := "format_option_help"
  qualname := "OptionContainer.format_option_help"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str ""]
  names := #["option_list", "help", "SUPPRESS_HELP", "append", "format_option", "join"]
  localsplusnames := #["self", "formatter", "result", "option"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .RETURN_VALUE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionContainer_format_option_help_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionContainer_format_option_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt10 rt11 rt15 : Rt) (arg0 a2 a6 it7 idx8 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionContainer_format_option_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ e c, (getIterStack e c (a6) : RM (List Val)) (rt5) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.ref (rt4).heap.size]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionContainer_format_option_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.str "") { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt12 rt13 rt16 rt17 rt18 rt22 : Rt) (arg0 a2 a6 it7 idx8 item10 idx11 a14 g15 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionContainer_format_option_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ e c, (getIterStack e c (a6) : RM (List Val)) (rt5) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item10) "help" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "SUPPRESS_HELP" r = .ok g15 { r with rt := rt16 }) →
    (((((if pyIs (rt16) (a14) (g15) then 1 else 0) ^^^ 0) != 0)) = true) →
    ((rt16).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [.ref (rt4).heap.size]) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt12 rt13 rt16 rt17 rt20 rt24 rt26 rt27 rt28 rt32 : Rt) (arg0 a2 a6 it7 idx8 item10 idx11 a14 g15 m18 self19 arg1 m21 self22 call23 call25 m29 self30 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionContainer_format_option_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "option_list" ({ rt4 with heap := (rt4).heap.push (.list ([] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ e c, (getIterStack e c (a6) : RM (List Val)) (rt5) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item10) "help" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "SUPPRESS_HELP" r = .ok g15 { r with rt := rt16 }) →
    (((((if pyIs (rt16) (a14) (g15) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getMethod ctx (.ref (rt4).heap.size) "append" (rt16) = .ok (m18, self19) rt17) →
    (∀ ctx, om.getMethod ctx (arg1) "format_option" (rt17) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [item10]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m18) (rt24) = .ok none (rt24)) →
    (isFunction (m18) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [call23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ((rt26).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt26) = .ok none rt27) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt27) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [.ref (rt4).heap.size]) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionContainer_format_option_help_wp : w17ag_Lib_optparse_py_OptionContainer_format_option_help_spec := by
  unfold w17ag_Lib_optparse_py_OptionContainer_format_option_help_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser___init___code (k_1 : Val) : Code :=
{
  name := "__init__"
  qualname := "OptionParser.__init__"
  flags := 134217731
  argcount := 11
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 11
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.bool true, k_1]
  names := #["OptionContainer", "__init__", "set_usage", "prog", "version", "allow_interspersed_args", "process_default_values", "IndentedHelpFormatter", "formatter", "set_parser", "epilog", "_populate_option_list", "_init_parsing_state"]
  localsplusnames := #["self", "usage", "option_list", "option_class", "version", "conflict_handler", "description", "formatter", "add_help_option", "prog", "epilog"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 144 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 112 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 160 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser___init___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "OptionContainer" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt13 rt14 rt15 rt16 rt18 rt20 rt21 rt22 rt24 rt28 rt29 rt30 rt35 rt36 rt40 : Rt) (k_1 g1 m4 self5 arg0 arg3 arg5 arg6 call6 m9 self10 arg1 call11 arg9 arg4 arg7 g17 call19 a23 m25 self26 call27 arg10 m31 self32 arg2 arg8 callkw34 m37 self38 call39 : Val) (kw33 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser___init___code k_1) →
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
    f.fast[7]? = some arg7 →
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "OptionContainer" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg3, arg5, arg6]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "set_usage" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg1]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "prog" (arg9) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "version" (arg4) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "allow_interspersed_args" (.bool true) (rt14) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "process_default_values" (.bool true) (rt15) = .ok () rt16) →
    (arg7 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "IndentedHelpFormatter" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) []) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (7 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "formatter" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "set_parser" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg0]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "epilog" (arg10) (rt28) = .ok () rt29) →
    (∀ ctx, om.getMethod ctx (arg0) "_populate_option_list" (rt29) = .ok (m31, self32) rt30) →
    (kwNames (k_1) (rt30) = .ok kw33 (rt30)) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [arg2, arg8]) kw33 (rt30) = .ok callkw34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_init_parsing_state" (rt35) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) []) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt13 rt14 rt15 rt16 rt17 rt18 rt20 rt24 rt25 rt26 rt31 rt32 rt36 : Rt) (k_1 g1 m4 self5 arg0 arg3 arg5 arg6 call6 m9 self10 arg1 call11 arg9 arg4 arg7 a19 m21 self22 call23 arg10 m27 self28 arg2 arg8 callkw30 m33 self34 call35 : Val) (kw29 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser___init___code k_1) →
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
    f.fast[7]? = some arg7 →
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "OptionContainer" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg3, arg5, arg6]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "set_usage" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg1]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "prog" (arg9) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "version" (arg4) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "allow_interspersed_args" (.bool true) (rt14) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "process_default_values" (.bool true) (rt15) = .ok () rt16) →
    (arg7 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "formatter" (arg7) (rt16) = .ok () rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "set_parser" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [arg0]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "epilog" (arg10) (rt24) = .ok () rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "_populate_option_list" (rt25) = .ok (m27, self28) rt26) →
    (kwNames (k_1) (rt26) = .ok kw29 (rt26)) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [arg2, arg8]) kw29 (rt26) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_init_parsing_state" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser___init___wp : w17ag_Lib_optparse_py_OptionParser___init___spec := by
  unfold w17ag_Lib_optparse_py_OptionParser___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser_set_usage_code (k_3 : Val) : Code :=
{
  name := "set_usage"
  qualname := "OptionParser.set_usage"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none, .str "%prog [options]", .str "usage: ", k_3]
  names := #["_", "usage", "SUPPRESS_USAGE", "lower", "startswith"]
  localsplusnames := #["self", "usage"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser_set_usage_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_set_usage_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 : Rt) (k_3 arg1 g1 call3 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_set_usage_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "%prog [options]"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "usage" (call3) (rt4) = .ok () rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_set_usage_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SUPPRESS_USAGE" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 25 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 : Rt) (k_3 arg1 g1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_set_usage_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SUPPRESS_USAGE" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg1) (g1) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ ctx, om.setAttr ctx (arg0) "usage" (.none) (rt2) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 rt16 rt17 : Rt) (k_3 arg1 g1 m4 self5 call6 m9 self10 call11 res15 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_set_usage_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SUPPRESS_USAGE" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg1) (g1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call6) "startswith" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "usage: "]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (k_3) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "usage" (res15) (rt16) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 rt15 : Rt) (k_3 arg1 g1 m4 self5 call6 m9 self10 call11 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_set_usage_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SUPPRESS_USAGE" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg1) (g1) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call6) "startswith" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "usage: "]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "usage" (arg1) (rt14) = .ok () rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser_set_usage_wp : w17ag_Lib_optparse_py_OptionParser_set_usage_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser_set_usage_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_code : Code :=
{
  name := "enable_interspersed_args"
  qualname := "OptionParser.enable_interspersed_args"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Set parsing to not stop on the first non-option, allowing\ninterspersing switches with command arguments. This is the\ndefault behavior. See also disable_interspersed_args() and the\nclass documentation description of the attribute\nallow_interspersed_args."]
  names := #["allow_interspersed_args"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "allow_interspersed_args" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "allow_interspersed_args" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_wp : w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_code : Code :=
{
  name := "disable_interspersed_args"
  qualname := "OptionParser.disable_interspersed_args"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Set parsing to stop on the first non-option. Use this if\nyou have a command processor which runs another command that\nhas options of its own and you want to make sure these options\ndon't get confused.\n"]
  names := #["allow_interspersed_args"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "allow_interspersed_args" (.bool false) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "allow_interspersed_args" (.bool false) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_wp : w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser_get_default_values_code : Code :=
{
  name := "get_default_values"
  qualname := "OptionParser.get_default_values"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none]
  names := #["process_default_values", "Values", "defaults", "copy", "_get_all_options", "get", "dest", "isinstance", "str", "get_opt_string", "check_value"]
  localsplusnames := #["self", "defaults", "option", "default", "opt_str"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 99 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 101 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser_get_default_values_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_get_default_values_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "process_default_values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt16 rt19 rt20 rt22 rt24 : Rt) (arg0 a2 a6 m8 self9 call10 m13 self14 call15 it17 idx18 g21 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_get_default_values_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "process_default_values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "defaults" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "copy" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_get_all_options" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) (rt16) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "Values" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call10]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt10 : Rt) (arg0 a2 g5 a8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_get_default_values_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "process_default_values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "Values" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "defaults" (rt6) = .ok a8 rt7) →
    (methodParts (g5) (rt7) = .ok none (rt7)) →
    (isFunction (g5) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [a8]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt16 rt19 rt22 rt23 rt26 rt29 rt31 rt33 rt35 rt37 rt38 rt42 rt43 rt47 rt48 rt50 rt51 rt53 rt55 : Rt) (arg0 a2 a6 m8 self9 call10 m13 self14 call15 it17 idx18 item20 idx21 m24 self25 a27 call28 g30 g32 call34 m39 self40 call41 m44 self45 call46 a49 g52 call54 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_get_default_values_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "process_default_values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "defaults" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "copy" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_get_all_options" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) (rt16) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok (some (item20, idx21)) rt22) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call10) "get" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getAttr ctx (item20) "dest" (rt23) = .ok a27 rt26) →
    (methodParts (m24) (rt26) = .ok none (rt26)) →
    (isFunction (m24) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "isinstance" r = .ok g30 { r with rt := rt31 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "str" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g30) (rt33) = .ok none (rt33)) →
    (isFunction (g30) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [call28, g32]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call34) (rt35) = .ok true rt37) →
    (∀ ctx, om.getMethod ctx (item20) "get_opt_string" (rt37) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) []) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item20) "check_value" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [call41, call28]) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (item20) "dest" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.setItem ctx (call10) (a49) (call46) (rt48) = .ok () rt50) →
    ((rt50).pendingExc = .null) →
    (∀ e, (virtualNext e (it17) (idx21) : RM (Option (Val × Val))) (rt50) = .ok none rt51) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt51 → loadGlobal e "Values" r = .ok g52 { r with rt := rt53 }) →
    (methodParts (g52) (rt53) = .ok none (rt53)) →
    (isFunction (g52) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (g52) (withSelf (.null) [call10]) [] (rt53) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (call54) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt16 rt19 rt22 rt23 rt26 rt29 rt31 rt33 rt35 rt37 rt38 rt40 rt42 : Rt) (arg0 a2 a6 m8 self9 call10 m13 self14 call15 it17 idx18 item20 idx21 m24 self25 a27 call28 g30 g32 call34 g39 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_get_default_values_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "process_default_values" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "defaults" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "copy" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_get_all_options" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) (rt16) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok (some (item20, idx21)) rt22) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call10) "get" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getAttr ctx (item20) "dest" (rt23) = .ok a27 rt26) →
    (methodParts (m24) (rt26) = .ok none (rt26)) →
    (isFunction (m24) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "isinstance" r = .ok g30 { r with rt := rt31 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "str" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g30) (rt33) = .ok none (rt33)) →
    (isFunction (g30) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [call28, g32]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call34) (rt35) = .ok false rt37) →
    ((rt37).pendingExc = .null) →
    (∀ e, (virtualNext e (it17) (idx21) : RM (Option (Val × Val))) (rt37) = .ok none rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "Values" r = .ok g39 { r with rt := rt40 }) →
    (methodParts (g39) (rt40) = .ok none (rt40)) →
    (isFunction (g39) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) [call10]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (call41) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser_get_default_values_wp : w17ag_Lib_optparse_py_OptionParser_get_default_values_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser_get_default_values_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser__get_args_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "_get_args"
  qualname := "OptionParser._get_args"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none, k_1, k_2]
  names := #["sys", "argv"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser__get_args_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser__get_args_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (k_1 k_2 arg1 g1 a4 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser__get_args_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "argv" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (k_1) (rt3) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser__get_args_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 31 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg1 res1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser__get_args_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (k_2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (res1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser__get_args_wp : w17ag_Lib_optparse_py_OptionParser__get_args_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser__get_args_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser__process_args_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "_process_args"
  qualname := "OptionParser._process_args"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "_process_args(largs : [string],\n                 rargs : [string],\n                 values : Values)\n\nProcess command-line arguments and populate 'values', consuming\noptions and arguments from 'rargs'.  If 'allow_interspersed_args' is\nfalse, stop at the first non-option argument.  If true, accumulate any\ninterspersed non-option arguments in 'largs'.\n", .str "--", k_2, k_3, .str "-"]
  names := #["_process_long_opt", "len", "_process_short_opts", "allow_interspersed_args", "append"]
  localsplusnames := #["self", "largs", "rargs", "values", "arg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 146 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 62 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 111 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .JUMP_BACKWARD, arg := 151 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser__process_args_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser__process_args_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser__process_args_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser__process_args_wp : w17ag_Lib_optparse_py_OptionParser__process_args_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser__process_args_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser_print_usage_code (k_1 : Val) : Code :=
{
  name := "print_usage"
  qualname := "OptionParser.print_usage"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "print_usage(file : file = stdout)\n\nPrint the usage message for the current program (self.usage) to\n'file' (default stdout).  Any occurrence of the string \"%prog\" in\nself.usage is replaced with the name of the current program\n(basename of sys.argv[0]).  Does nothing if self.usage is empty\nor not defined.\n", k_1]
  names := #["usage", "print", "get_usage"]
  localsplusnames := #["self", "file"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser_print_usage_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_print_usage_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 rt14 : Rt) (k_1 arg0 a2 g5 m8 self9 call10 arg1 callkw13 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_print_usage_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "print" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getMethod ctx (arg0) "get_usage" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (kwNames (k_1) (rt11) = .ok kw12 (rt11)) →
    (methodParts (g5) (rt11) = .ok none (rt11)) →
    (isFunction (g5) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [call10, arg1]) kw12 (rt11) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_print_usage_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser_print_usage_wp : w17ag_Lib_optparse_py_OptionParser_print_usage_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser_print_usage_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser_print_version_code (k_1 : Val) : Code :=
{
  name := "print_version"
  qualname := "OptionParser.print_version"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "print_version(file : file = stdout)\n\nPrint the version message for this program (self.version) to\n'file' (default stdout).  As with print_usage(), any occurrence\nof \"%prog\" in self.version is replaced by the current program's\nname.  Does nothing if self.version is empty or undefined.\n", k_1]
  names := #["version", "print", "get_version"]
  localsplusnames := #["self", "file"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser_print_version_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_print_version_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "version" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 rt14 : Rt) (k_1 arg0 a2 g5 m8 self9 call10 arg1 callkw13 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_print_version_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "version" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "print" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getMethod ctx (arg0) "get_version" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (kwNames (k_1) (rt11) = .ok kw12 (rt11)) →
    (methodParts (g5) (rt11) = .ok none (rt11)) →
    (isFunction (g5) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [call10, arg1]) kw12 (rt11) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_print_version_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "version" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser_print_version_wp : w17ag_Lib_optparse_py_OptionParser_print_version_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser_print_version_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_optparse_py_OptionParser_format_help_code : Code :=
{
  name := "format_help"
  qualname := "OptionParser.format_help"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none, .str "\n"]
  names := #["formatter", "usage", "append", "get_usage", "description", "format_description", "format_option_help", "format_epilog", "join"]
  localsplusnames := #["self", "formatter", "result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_optparse_py_OptionParser_format_help_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 21 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt14 rt16 rt18 rt19 rt22 rt23 rt26 rt30 rt32 rt34 rt35 rt38 rt42 rt44 rt45 rt48 rt52 rt54 rt55 rt59 : Rt) (arg1 arg0 a2 a4 m8 self9 m11 self12 call13 res15 call17 a20 m24 self25 m27 self28 call29 res31 call33 m36 self37 m39 self40 call41 call43 m46 self47 m49 self50 call51 call53 m56 self57 call58 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "get_usage" (rt7) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call13) (.str "\n") (rt14) = .ok res15 rt16) →
    (methodParts (m8) (rt16) = .ok none (rt16)) →
    (isFunction (m8) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [res15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok true rt22) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "format_description" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a2]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call29) (.str "\n") (rt30) = .ok res31 rt32) →
    (methodParts (m24) (rt32) = .ok none (rt32)) →
    (isFunction (m24) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [res31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt34) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt35) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [a2]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (methodParts (m36) (rt42) = .ok none (rt42)) →
    (isFunction (m36) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [call41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt44) = .ok (m46, self47) rt45) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt45) = .ok (m49, self50) rt48) →
    (methodParts (m49) (rt48) = .ok none (rt48)) →
    (isFunction (m49) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m49) (withSelf (self50) [a2]) [] (rt48) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (methodParts (m46) (rt52) = .ok none (rt52)) →
    (isFunction (m46) (rt52) = .ok false (rt52)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) [call51]) [] (rt52) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt54) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) [.ref (rt1).heap.size]) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 60) f none rt = .ok (call58) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt14 rt16 rt18 rt19 rt22 rt23 rt26 rt30 rt32 rt33 rt36 rt40 rt42 rt43 rt47 : Rt) (arg1 arg0 a2 a4 m8 self9 m11 self12 call13 res15 call17 a20 m24 self25 m27 self28 call29 call31 m34 self35 m37 self38 call39 call41 m44 self45 call46 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "get_usage" (rt7) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call13) (.str "\n") (rt14) = .ok res15 rt16) →
    (methodParts (m8) (rt16) = .ok none (rt16)) →
    (isFunction (m8) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [res15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok false rt22) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a2]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt32) = .ok (m34, self35) rt33) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt33) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [a2]) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (methodParts (m34) (rt40) = .ok none (rt40)) →
    (isFunction (m34) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [call39]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [.ref (rt1).heap.size]) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (call46) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt18 rt20 rt22 rt23 rt26 rt30 rt32 rt33 rt36 rt40 rt42 rt43 rt47 : Rt) (arg1 arg0 a2 a4 a8 m12 self13 m15 self16 call17 res19 call21 m24 self25 m27 self28 call29 call31 m34 self35 m37 self38 call39 call41 m44 self45 call46 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.isTrue ctx (a8) (rt7) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt10) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getMethod ctx (arg0) "format_description" (rt11) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [a2]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call17) (.str "\n") (rt18) = .ok res19 rt20) →
    (methodParts (m12) (rt20) = .ok none (rt20)) →
    (isFunction (m12) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [res19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a2]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt32) = .ok (m34, self35) rt33) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt33) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [a2]) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (methodParts (m34) (rt40) = .ok none (rt40)) →
    (isFunction (m34) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [call39]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [.ref (rt1).heap.size]) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (call46) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt14 rt18 rt20 rt21 rt24 rt28 rt30 rt31 rt35 : Rt) (arg1 arg0 a2 a4 a8 m12 self13 m15 self16 call17 call19 m22 self23 m25 self26 call27 call29 m32 self33 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "formatter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.isTrue ctx (a8) (rt7) = .ok false rt10) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt10) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt11) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [a2]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (m12) (rt18) = .ok none (rt18)) →
    (isFunction (m12) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref (rt1).heap.size) "append" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [a2]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m22) (rt28) = .ok none (rt28)) →
    (isFunction (m22) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt30) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [.ref (rt1).heap.size]) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (call34) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt12 rt14 rt16 rt17 rt20 rt21 rt24 rt28 rt30 rt32 rt33 rt36 rt40 rt42 rt43 rt46 rt50 rt52 rt53 rt57 : Rt) (arg1 arg0 a2 m6 self7 m9 self10 call11 res13 call15 a18 m22 self23 m25 self26 call27 res29 call31 m34 self35 m37 self38 call39 call41 m44 self45 m47 self48 call49 call51 m54 self55 call56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getMethod ctx (arg0) "get_usage" (rt5) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call11) (.str "\n") (rt12) = .ok res13 rt14) →
    (methodParts (m6) (rt14) = .ok none (rt14)) →
    (isFunction (m6) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "format_description" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg1]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call27) (.str "\n") (rt28) = .ok res29 rt30) →
    (methodParts (m22) (rt30) = .ok none (rt30)) →
    (isFunction (m22) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [res29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt32) = .ok (m34, self35) rt33) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt33) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [arg1]) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (methodParts (m34) (rt40) = .ok none (rt40)) →
    (isFunction (m34) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [call39]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt42) = .ok (m44, self45) rt43) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt43) = .ok (m47, self48) rt46) →
    (methodParts (m47) (rt46) = .ok none (rt46)) →
    (isFunction (m47) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (m47) (withSelf (self48) [arg1]) [] (rt46) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (methodParts (m44) (rt50) = .ok none (rt50)) →
    (isFunction (m44) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [call49]) [] (rt50) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt52) = .ok (m54, self55) rt53) →
    (methodParts (m54) (rt53) = .ok none (rt53)) →
    (isFunction (m54) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt53) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (call56) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt12 rt14 rt16 rt17 rt20 rt21 rt24 rt28 rt30 rt31 rt34 rt38 rt40 rt41 rt45 : Rt) (arg1 arg0 a2 m6 self7 m9 self10 call11 res13 call15 a18 m22 self23 m25 self26 call27 call29 m32 self33 m35 self36 call37 call39 m42 self43 call44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getMethod ctx (arg0) "get_usage" (rt5) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call11) (.str "\n") (rt12) = .ok res13 rt14) →
    (methodParts (m6) (rt14) = .ok none (rt14)) →
    (isFunction (m6) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg1]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m22) (rt28) = .ok none (rt28)) →
    (isFunction (m22) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt31) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [arg1]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (methodParts (m32) (rt38) = .ok none (rt38)) →
    (isFunction (m32) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call37]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt40) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (call44) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt16 rt18 rt20 rt21 rt24 rt28 rt30 rt31 rt34 rt38 rt40 rt41 rt45 : Rt) (arg1 arg0 a2 a6 m10 self11 m13 self14 call15 res17 call19 m22 self23 m25 self26 call27 call29 m32 self33 m35 self36 call37 call39 m42 self43 call44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt8) = .ok (m10, self11) rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "format_description" (rt9) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg1]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call15) (.str "\n") (rt16) = .ok res17 rt18) →
    (methodParts (m10) (rt18) = .ok none (rt18)) →
    (isFunction (m10) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg1]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m22) (rt28) = .ok none (rt28)) →
    (isFunction (m22) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt31) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [arg1]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (methodParts (m32) (rt38) = .ok none (rt38)) →
    (isFunction (m32) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call37]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt40) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (call44) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt16 rt18 rt19 rt22 rt26 rt28 rt29 rt33 : Rt) (arg1 arg0 a2 a6 m10 self11 m13 self14 call15 call17 m20 self21 m23 self24 call25 call27 m30 self31 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_optparse_py_OptionParser_format_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "usage" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "description" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt8) = .ok (m10, self11) rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "format_option_help" (rt9) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg1]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m10) (rt16) = .ok none (rt16)) →
    (isFunction (m10) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getMethod ctx (arg0) "format_epilog" (rt19) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [arg1]) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (methodParts (m20) (rt26) = .ok none (rt26)) →
    (isFunction (m20) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [call25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call32) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w17ag_Lib_optparse_py_OptionParser_format_help_wp : w17ag_Lib_optparse_py_OptionParser_format_help_spec := by
  unfold w17ag_Lib_optparse_py_OptionParser_format_help_spec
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


def w17ag_Lib_os_py__Environ___delitem___code : Code :=
{
  name := "__delitem__"
  qualname := "_Environ.__delitem__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["encodekey", "unsetenv", "_data", "KeyError"]
  localsplusnames := #["self", "key", "encodedkey"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RAISE_VARARGS, arg := 2 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[159, 13, 46, 0, 174, 24, 65, 6, 3]
}

def w17ag_Lib_os_py__Environ___delitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__Environ___delitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "encodekey" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt12 : Rt) (arg0 m2 self3 arg1 call4 g6 call8 a11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__Environ___delitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "encodekey" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "unsetenv" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (g6) (rt7) = .ok none (rt7)) →
    (isFunction (g6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call4]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_data" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.delItem ctx (a11) (call4) (rt10) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17ag_Lib_os_py__Environ___delitem___wp : w17ag_Lib_os_py__Environ___delitem___spec := by
  unfold w17ag_Lib_os_py__Environ___delitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_os_py__spawnvef_code : Code :=
{
  name := "_spawnvef"
  qualname := "_spawnvef"
  flags := 3
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "argv must be a tuple or a list", .str "argv first element cannot be empty"]
  names := #["isinstance", "tuple", "list", "TypeError", "ValueError", "fork", "_exit", "P_NOWAIT", "waitpid", "WIFSTOPPED", "waitstatus_to_exitcode"]
  localsplusnames := #["mode", "file", "args", "env", "func", "pid", "wpid", "sts"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 103 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 127 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 30, 12, 66, 49, 0, 193, 44, 9, 66, 49, 0, 194, 49, 13, 67, 1, 3]
}

def w17ag_Lib_os_py__spawnvef_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__spawnvef_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 arg2 g3 g5 call7 g11 call13 ev15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__spawnvef_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "TypeError" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [.str "argv must be a tuple or a list"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call13) (Val.null) (rt14) = .error (.exc ev15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .error (.exc (ev15)) (excFinalRt P { f with instrPtr := 40 } (ev15) (rt16))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg2 g3 g5 call7 g13 call15 ev17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__spawnvef_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "ValueError" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str "argv first element cannot be empty"]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call15) (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 74 } (ev17) (rt18))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (g1 arg2 g3 g5 call7 res13 g17 call19 ev21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__spawnvef_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok true rt12) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (Val.int 0) (rt12) = .ok res13 rt14) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "ValueError" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [.str "argv first element cannot be empty"]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call19) (Val.null) (rt20) = .error (.exc ev21) rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .error (.exc (ev21)) (excFinalRt P { f with instrPtr := 74 } (ev21) (rt22))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 : Rt) (g1 arg2 g3 g5 call7 res13 g17 call19 arg3 arg4 arg1 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__spawnvef_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok true rt12) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (Val.int 0) (rt12) = .ok res13 rt14) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "fork" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) []) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (arg3 = .none) →
    (methodParts (arg4) (rt22) = .ok none (rt22)) →
    (isFunction (arg4) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) [arg1, arg2]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 : Rt) (g1 arg2 g3 g5 call7 res13 g17 call19 arg3 arg4 arg1 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__spawnvef_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "list" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok true rt12) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (Val.int 0) (rt12) = .ok res13 rt14) →
    (∀ ctx, om.isTrue ctx (res13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "fork" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) []) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (arg3 ≠ .none) →
    (methodParts (arg4) (rt22) = .ok none (rt22)) →
    (isFunction (arg4) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (arg4) (withSelf (.null) [arg1, arg2, arg3]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w17ag_Lib_os_py__spawnvef_wp : w17ag_Lib_os_py__spawnvef_spec := by
  unfold w17ag_Lib_os_py__spawnvef_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_os_py_popen_code (k_4 : Val) (k_5 : Val) (k_6 : Val) : Code :=
{
  name := "popen"
  qualname := "popen"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "invalid cmd type (%s, expected string)", .str "r", .str "invalid mode %r", .str "popen() does not support unbuffered streams", k_4, k_5, k_6]
  names := #["isinstance", "str", "TypeError", "type", "ValueError", "subprocess", "Popen", "PIPE", "_wrap_close", "stdout", "stdin"]
  localsplusnames := #["cmd", "mode", "buffering", "subprocess", "proc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 6 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 22 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL_KW, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_os_py_popen_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 k_5 k_6 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py_popen_code k_4 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (k_4 k_5 k_6 g1 arg0 g3 call5 g9 g11 call13 res15 call17 ev19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py_popen_code k_4 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "TypeError" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "type" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "invalid cmd type (%s, expected string)") (call13) (rt14) = .ok res15 rt16) →
    (methodParts (g9) (rt16) = .ok none (rt16)) →
    (isFunction (g9) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [res15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call17) (Val.null) (rt18) = .error (.exc ev19) rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev19)) (excFinalRt P { f with instrPtr := 50 } (ev19) (rt20))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (k_4 k_5 k_6 g1 arg0 g3 call5 arg1 g11 res13 call15 ev17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py_popen_code k_4 k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.contains ctx (k_6) (arg1) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "ValueError" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.binaryOp ctx 6 (.str "invalid mode %r") (arg1) (rt12) = .ok res13 rt14) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call15) (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 75 } (ev17) (rt18)))

theorem w17ag_Lib_os_py_popen_wp : w17ag_Lib_os_py_popen_spec := by
  unfold w17ag_Lib_os_py_popen_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_os_py__fspath_code : Code :=
{
  name := "_fspath"
  qualname := "_fspath"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return the path representation of a path-like object.\n\nIf str or bytes is passed in, it is returned unchanged. Otherwise the\nos.PathLike interface is used to get the path representation. If the\npath representation is not str or bytes, TypeError is raised. If the\nprovided path is not str, bytes, or os.PathLike, TypeError is raised.\n", .str "__fspath__", .str "expected str, bytes or os.PathLike object, not ", .str "expected {}.__fspath__() to return str or bytes, not {}"]
  names := #["isinstance", "str", "bytes", "type", "__fspath__", "AttributeError", "hasattr", "TypeError", "__name__", "format"]
  localsplusnames := #["path", "path_type", "path_repr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 49 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RAISE_VARARGS, arg := 2 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[172, 17, 66, 19, 0, 194, 19, 65, 49, 68, 4, 3]
}

def w17ag_Lib_os_py__fspath_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__fspath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 g3 g5 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__fspath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (arg0) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 rt21 rt23 rt25 rt27 rt29 : Rt) (g1 arg0 g3 g5 call7 g11 call13 m16 self17 call18 g20 g22 g24 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__fspath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "type" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call13) "__fspath__" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg0]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "isinstance" r = .ok g20 { r with rt := rt21 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "str" r = .ok g22 { r with rt := rt23 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "bytes" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g20) ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) }) = .ok none ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) })) →
    (isFunction (g20) ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) }) = .ok false ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call18, .ref (rt25).heap.size]) [] ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) }) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok true rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (call18) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt32 rt35 rt38 rt40 rt41 rt44 rt46 rt48 : Rt) (g1 arg0 g3 g5 call7 g11 call13 m16 self17 call18 g20 g22 g24 call26 g30 m33 self34 a36 g37 call39 a42 call43 call45 ev47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_os_py__fspath_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "type" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call13) "__fspath__" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg0]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "isinstance" r = .ok g20 { r with rt := rt21 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "str" r = .ok g22 { r with rt := rt23 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "bytes" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g20) ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) }) = .ok none ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) })) →
    (isFunction (g20) ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) }) = .ok false ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call18, .ref (rt25).heap.size]) [] ({ rt25 with heap := (rt25).heap.push (.tuple ([g22, g24] : List Val).toArray) }) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok false rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "TypeError" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getMethod ctx (.str "expected {}.__fspath__() to return str or bytes, not {}") "format" (rt31) = .ok (m33, self34) rt32) →
    (∀ ctx, om.getAttr ctx (call13) "__name__" (rt32) = .ok a36 rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "type" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g37) (rt38) = .ok none (rt38)) →
    (isFunction (g37) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g37) (withSelf (.null) [call18]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call39) "__name__" (rt40) = .ok a42 rt41) →
    (methodParts (m33) (rt41) = .ok none (rt41)) →
    (isFunction (m33) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [a36, a42]) [] (rt41) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (methodParts (g30) (rt44) = .ok none (rt44)) →
    (isFunction (g30) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [call43]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call45) (Val.null) (rt46) = .error (.exc ev47) rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .error (.exc (ev47)) (excFinalRt P { f with instrPtr := 146 } (ev47) (rt48)))

theorem w17ag_Lib_os_py__fspath_wp : w17ag_Lib_os_py__fspath_spec := by
  unfold w17ag_Lib_os_py__fspath_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_pdb_py_find_first_executable_line_code : Code :=
{
  name := "find_first_executable_line"
  qualname := "find_first_executable_line"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Try to find the first executable line of the code object.\n\nEquivalently, find the line number of the instruction that's\nafter RESUME\n\nReturn code.co_firstlineno if no executable line is found.\n", .str "RESUME"]
  names := #["dis", "get_instructions", "opname", "positions", "lineno", "co_firstlineno"]
  localsplusnames := #["code", "prev", "instr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 90 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 82 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_BACKWARD, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_pdb_py_find_first_executable_line_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py_find_first_executable_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dis" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt10 rt11 : Rt) (g1 a4 arg0 call5 it7 idx8 a12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py_find_first_executable_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dis" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "get_instructions" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "co_firstlineno" (rt10) = .ok a12 rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (a12) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt12 rt13 rt14 : Rt) (g1 a4 arg0 call5 it7 idx8 item10 idx11 a15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py_find_first_executable_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dis" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "get_instructions" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (2 < f.fast.size) →
    (1 < f.fast.size) →
    ((rt12).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt12) = .ok none rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "co_firstlineno" (rt13) = .ok a15 rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (a15) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17ag_Lib_pdb_py_find_first_executable_line_wp : w17ag_Lib_pdb_py_find_first_executable_line_spec := by
  unfold w17ag_Lib_pdb_py_find_first_executable_line_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_pdb_py_lasti2lineno_code : Code :=
{
  name := "lasti2lineno"
  qualname := "lasti2lineno"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["list", "dis", "findlinestarts", "reverse"]
  localsplusnames := #["code", "lasti", "linestarts", "i", "lineno"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .SWAP, arg := 3 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17ag_Lib_pdb_py_lasti2lineno_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py_lasti2lineno_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt11 rt15 rt18 rt19 : Rt) (g1 g3 a6 arg0 call7 call9 m12 self13 call14 it16 idx17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py_lasti2lineno_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "dis" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "findlinestarts" (rt4) = .ok a6 rt5) →
    (methodParts (a6) (rt5) = .ok none (rt5)) →
    (isFunction (a6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) [arg0]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call9) "reverse" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call9) : RM (List Val)) (rt15) = .ok [it16, idx17] rt18) →
    (∀ e, (virtualNext e (it16) (idx17) : RM (Option (Val × Val))) (rt18) = .ok none rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (Val.int 0) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w17ag_Lib_pdb_py_lasti2lineno_wp : w17ag_Lib_pdb_py_lasti2lineno_spec := by
  unfold w17ag_Lib_pdb_py_lasti2lineno_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_pdb_py__ZipTarget___init___code : Code :=
{
  name := "__init__"
  qualname := "_ZipTarget.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0), .str "ImportError: "]
  names := #["runpy", "os", "path", "realpath", "_target", "sys", "insert", "_get_main_module_details", "_spec", "_code", "ImportError", "print", "exit", "Exception", "traceback", "print_exc"]
  localsplusnames := #["self", "target", "runpy", "_", "e"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 48 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST, arg := 4 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .DELETE_FAST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 4 }, { op := .DELETE_FAST, arg := 4 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 21, 29, 65, 52, 0, 193, 52, 11, 67, 38, 3, 193, 63, 36, 66, 41, 3, 194, 41, 57, 67, 38, 3, 195, 37, 1, 67, 38, 3]
}

def w17ag_Lib_pdb_py__ZipTarget___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (mod1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py__ZipTarget___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "runpy" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "os" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 6 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt12 rt14 rt15 rt17 rt20 rt23 rt24 rt28 rt32 rt33 rt34 : Rt) (mod1 g3 a6 m8 self9 arg1 call10 arg0 g13 a16 m18 self19 a21 call22 m25 self26 call27 u29 u30 u31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py__ZipTarget___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx (fr : Frame), om.importName ctx fr "runpy" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "os" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "path" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "realpath" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_target" (call10) (rt11) = .ok () rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "sys" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "path" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "insert" (rt15) = .ok (m18, self19) rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_target" (rt17) = .ok a21 rt20) →
    (methodParts (m18) (rt20) = .ok none (rt20)) →
    (isFunction (m18) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [Val.int 0, a21]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (mod1) "_get_main_module_details" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call27) 3 none : RM (List Val)) (rt28) = .ok [u29, u30, u31] rt32) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_spec" (u30) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_code" (u31) (rt33) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17ag_Lib_pdb_py__ZipTarget___init___wp : w17ag_Lib_pdb_py__ZipTarget___init___spec := by
  unfold w17ag_Lib_pdb_py__ZipTarget___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17ag_Lib_pdb_py__pyrepl_available_code (k_2 : Val) : Code :=
{
  name := "_pyrepl_available"
  qualname := "_pyrepl_available"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "return whether pdb should use _pyrepl for input", .str "PYTHON_BASIC_REPL", k_2]
  names := #["os", "getenv", "_pyrepl.main", "CAN_USE_PYREPL", "ModuleNotFoundError"]
  localsplusnames := #["CAN_USE_PYREPL"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .IMPORT_NAME, arg := 10 }, { op := .IMPORT_FROM, arg := 3 }, { op := .STORE_FAST, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[163, 6, 43, 0, 171, 13, 60, 3, 187, 1, 60, 3]
}

def w17ag_Lib_pdb_py__pyrepl_available_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py__pyrepl_available_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 : Rt) (k_2 g1 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py__pyrepl_available_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "getenv" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "PYTHON_BASIC_REPL"]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.bool false) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 : Rt) (k_2 g1 a4 call5 mod9 impv11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17ag_Lib_pdb_py__pyrepl_available_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "getenv" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "PYTHON_BASIC_REPL"]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx (fr : Frame), om.importName ctx fr "_pyrepl.main" (k_2) (Val.int 0) (rt8) = .ok mod9 rt10) →
    ((om.isLazyImport (mod9) : RM Bool) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.importFrom ctx (mod9) "CAN_USE_PYREPL" (rt10) = .ok impv11 rt12) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (impv11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17ag_Lib_pdb_py__pyrepl_available_wp : w17ag_Lib_pdb_py__pyrepl_available_spec := by
  unfold w17ag_Lib_pdb_py__pyrepl_available_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17ag-Lib-multiprocessing-util-py--exit-function"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["_exit_function"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 9 paths, sha256=3094ffba1eb29a20)."
    source := "Lib/multiprocessing/util.py:_exit_function"
    status := .proven
    prop := ``w17ag_Lib_multiprocessing_util_py__exit_function_spec
    thm := some ``w17ag_Lib_multiprocessing_util_py__exit_function_wp },
  { id := "bytecode-wp-w17ag-Lib-multiprocessing-util-py--close-stdin"
    pyFile := "Lib/multiprocessing/util.py"
    pyFns := ["_close_stdin"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 3 paths, sha256=21cd5564fe170465)."
    source := "Lib/multiprocessing/util.py:_close_stdin"
    status := .proven
    prop := ``w17ag_Lib_multiprocessing_util_py__close_stdin_spec
    thm := some ``w17ag_Lib_multiprocessing_util_py__close_stdin_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-HelpFormatter---init--"
    pyFile := "Lib/optparse.py"
    pyFns := ["HelpFormatter.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (10/14 non-trivial mutants killed, 3 paths, sha256=db18ecd56dfc5d1b)."
    source := "Lib/optparse.py:HelpFormatter.__init__"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_HelpFormatter___init___spec
    thm := some ``w17ag_Lib_optparse_py_HelpFormatter___init___wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-TitledHelpFormatter-format-heading"
    pyFile := "Lib/optparse.py"
    pyFns := ["TitledHelpFormatter.format_heading"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=8066bcf14d6b4d2f)."
    source := "Lib/optparse.py:TitledHelpFormatter.format_heading"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_spec
    thm := some ``w17ag_Lib_optparse_py_TitledHelpFormatter_format_heading_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-Option--set-opt-strings"
    pyFile := "Lib/optparse.py"
    pyFns := ["Option._set_opt_strings"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 2 paths, sha256=6f33d55004e13803)."
    source := "Lib/optparse.py:Option._set_opt_strings"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_Option__set_opt_strings_spec
    thm := some ``w17ag_Lib_optparse_py_Option__set_opt_strings_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-Option--set-attrs"
    pyFile := "Lib/optparse.py"
    pyFns := ["Option._set_attrs"]
    statement := "Certified bytecode WP with E37 blind external spec (10/10 non-trivial mutants killed, 5 paths, sha256=5aaac0a8ea074613)."
    source := "Lib/optparse.py:Option._set_attrs"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_Option__set_attrs_spec
    thm := some ``w17ag_Lib_optparse_py_Option__set_attrs_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-Option--check-dest"
    pyFile := "Lib/optparse.py"
    pyFns := ["Option._check_dest"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 9 paths, sha256=4b0c7b77ecf6d67d)."
    source := "Lib/optparse.py:Option._check_dest"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_Option__check_dest_spec
    thm := some ``w17ag_Lib_optparse_py_Option__check_dest_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-Values---init--"
    pyFile := "Lib/optparse.py"
    pyFns := ["Values.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 4 paths, sha256=c737a12a8316cb62)."
    source := "Lib/optparse.py:Values.__init__"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_Values___init___spec
    thm := some ``w17ag_Lib_optparse_py_Values___init___wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-Values---eq--"
    pyFile := "Lib/optparse.py"
    pyFns := ["Values.__eq__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=2108488e2ddec96e)."
    source := "Lib/optparse.py:Values.__eq__"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_Values___eq___spec
    thm := some ``w17ag_Lib_optparse_py_Values___eq___wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-Values--update-careful"
    pyFile := "Lib/optparse.py"
    pyFns := ["Values._update_careful"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 5 paths, sha256=1acfca816cf835cc)."
    source := "Lib/optparse.py:Values._update_careful"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_Values__update_careful_spec
    thm := some ``w17ag_Lib_optparse_py_Values__update_careful_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-Values-read-file"
    pyFile := "Lib/optparse.py"
    pyFns := ["Values.read_file"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=26bbdcb873b09077)."
    source := "Lib/optparse.py:Values.read_file"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_Values_read_file_spec
    thm := some ``w17ag_Lib_optparse_py_Values_read_file_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionContainer-format-option-help"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionContainer.format_option_help"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 5 paths, sha256=3a67c8eeec97b3a2)."
    source := "Lib/optparse.py:OptionContainer.format_option_help"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionContainer_format_option_help_spec
    thm := some ``w17ag_Lib_optparse_py_OptionContainer_format_option_help_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser---init--"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 3 paths, sha256=087d9238f0906b7e)."
    source := "Lib/optparse.py:OptionParser.__init__"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser___init___spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser___init___wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser-set-usage"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.set_usage"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 6 paths, sha256=ebc585a4d6d2ff0a)."
    source := "Lib/optparse.py:OptionParser.set_usage"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser_set_usage_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser_set_usage_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser-enable-interspersed-args"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.enable_interspersed_args"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=de78cb2ca3600f32)."
    source := "Lib/optparse.py:OptionParser.enable_interspersed_args"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser_enable_interspersed_args_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser-disable-interspersed-args"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.disable_interspersed_args"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c04622e81f2e0623)."
    source := "Lib/optparse.py:OptionParser.disable_interspersed_args"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser_disable_interspersed_args_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser-get-default-values"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.get_default_values"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 5 paths, sha256=a0274cb69ac7f16b)."
    source := "Lib/optparse.py:OptionParser.get_default_values"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser_get_default_values_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser_get_default_values_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser--get-args"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser._get_args"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=8001930a7c90dad6)."
    source := "Lib/optparse.py:OptionParser._get_args"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser__get_args_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser__get_args_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser--process-args"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser._process_args"]
    statement := "Certified bytecode WP with E37 blind external spec (13/16 non-trivial mutants killed, 2 paths, sha256=d36e1dd1a2150aef)."
    source := "Lib/optparse.py:OptionParser._process_args"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser__process_args_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser__process_args_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser-print-usage"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.print_usage"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=58b47ca994c2c6f3)."
    source := "Lib/optparse.py:OptionParser.print_usage"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser_print_usage_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser_print_usage_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser-print-version"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.print_version"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=58b47ca994c2c6f3)."
    source := "Lib/optparse.py:OptionParser.print_version"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser_print_version_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser_print_version_wp },
  { id := "bytecode-wp-w17ag-Lib-optparse-py-OptionParser-format-help"
    pyFile := "Lib/optparse.py"
    pyFns := ["OptionParser.format_help"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 10 paths, sha256=b18db13db0100e16)."
    source := "Lib/optparse.py:OptionParser.format_help"
    status := .proven
    prop := ``w17ag_Lib_optparse_py_OptionParser_format_help_spec
    thm := some ``w17ag_Lib_optparse_py_OptionParser_format_help_wp },
  { id := "bytecode-wp-w17ag-Lib-os-py--Environ---delitem--"
    pyFile := "Lib/os.py"
    pyFns := ["_Environ.__delitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=62200d60432c4831)."
    source := "Lib/os.py:_Environ.__delitem__"
    status := .proven
    prop := ``w17ag_Lib_os_py__Environ___delitem___spec
    thm := some ``w17ag_Lib_os_py__Environ___delitem___wp },
  { id := "bytecode-wp-w17ag-Lib-os-py--spawnvef"
    pyFile := "Lib/os.py"
    pyFns := ["_spawnvef"]
    statement := "Certified bytecode WP with E37 blind external spec (10/16 non-trivial mutants killed, 6 paths, sha256=efdbdedab93d1c6d)."
    source := "Lib/os.py:_spawnvef"
    status := .proven
    prop := ``w17ag_Lib_os_py__spawnvef_spec
    thm := some ``w17ag_Lib_os_py__spawnvef_wp },
  { id := "bytecode-wp-w17ag-Lib-os-py-popen"
    pyFile := "Lib/os.py"
    pyFns := ["popen"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 3 paths, sha256=521301b931c76022)."
    source := "Lib/os.py:popen"
    status := .proven
    prop := ``w17ag_Lib_os_py_popen_spec
    thm := some ``w17ag_Lib_os_py_popen_wp },
  { id := "bytecode-wp-w17ag-Lib-os-py--fspath"
    pyFile := "Lib/os.py"
    pyFns := ["_fspath"]
    statement := "Certified bytecode WP with E37 blind external spec (8/16 non-trivial mutants killed, 4 paths, sha256=5783ef355c2206bd)."
    source := "Lib/os.py:_fspath"
    status := .proven
    prop := ``w17ag_Lib_os_py__fspath_spec
    thm := some ``w17ag_Lib_os_py__fspath_wp },
  { id := "bytecode-wp-w17ag-Lib-pdb-py-find-first-executable-line"
    pyFile := "Lib/pdb.py"
    pyFns := ["find_first_executable_line"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 3 paths, sha256=eed05e2a0f034b7c)."
    source := "Lib/pdb.py:find_first_executable_line"
    status := .proven
    prop := ``w17ag_Lib_pdb_py_find_first_executable_line_spec
    thm := some ``w17ag_Lib_pdb_py_find_first_executable_line_wp },
  { id := "bytecode-wp-w17ag-Lib-pdb-py-lasti2lineno"
    pyFile := "Lib/pdb.py"
    pyFns := ["lasti2lineno"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=20f728d7b330c494)."
    source := "Lib/pdb.py:lasti2lineno"
    status := .proven
    prop := ``w17ag_Lib_pdb_py_lasti2lineno_spec
    thm := some ``w17ag_Lib_pdb_py_lasti2lineno_wp },
  { id := "bytecode-wp-w17ag-Lib-pdb-py--ZipTarget---init--"
    pyFile := "Lib/pdb.py"
    pyFns := ["_ZipTarget.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 2 paths, sha256=db8f72074cf772dd)."
    source := "Lib/pdb.py:_ZipTarget.__init__"
    status := .proven
    prop := ``w17ag_Lib_pdb_py__ZipTarget___init___spec
    thm := some ``w17ag_Lib_pdb_py__ZipTarget___init___wp },
  { id := "bytecode-wp-w17ag-Lib-pdb-py--pyrepl-available"
    pyFile := "Lib/pdb.py"
    pyFns := ["_pyrepl_available"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=5c06944579e063b7)."
    source := "Lib/pdb.py:_pyrepl_available"
    status := .proven
    prop := ``w17ag_Lib_pdb_py__pyrepl_available_spec
    thm := some ``w17ag_Lib_pdb_py__pyrepl_available_wp }
]

end PyLean.Bytecode.Wave17ag
