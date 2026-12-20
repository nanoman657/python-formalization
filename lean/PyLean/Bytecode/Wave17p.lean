import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17p): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17p

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_code : Code :=
{
  name := "connection_lost"
  qualname := "WriteSubprocessPipeProto.connection_lost"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bool true]
  names := #["disconnected", "proc", "_pipe_connection_lost", "fd"]
  localsplusnames := #["self", "exc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "disconnected" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt7 rt10 rt11 : Rt) (arg0 a3 m5 self6 a8 arg1 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "disconnected" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "proc" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.getMethod ctx (a3) "_pipe_connection_lost" (rt2) = .ok (m5, self6) rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "fd" (rt4) = .ok a8 rt7) →
    (methodParts (m5) (rt7) = .ok none (rt7)) →
    (isFunction (m5) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [a8, arg1]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "proc" (.none) (rt10) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_wp : w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_spec := by
  unfold w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_base_tasks_py__task_repr_info_code : Code :=
{
  name := "_task_repr_info"
  qualname := "_task_repr_info"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "cancelling", .str "name=%r", .str "wait_for=", .str "coro=<", .str ">"]
  names := #["base_futures", "_future_repr_info", "cancelling", "done", "insert", "get_name", "_fut_waiter", "_coro", "coroutines", "_format_coroutine"]
  localsplusnames := #["task", "info", "coro"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_base_tasks_py__task_repr_info_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt17 rt21 rt23 rt25 rt26 rt28 rt31 rt33 rt34 rt36 rt39 rt40 rt44 rt46 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 m18 self19 call20 res22 call24 a27 a29 g32 a35 a37 call38 m41 self42 fmt43 call45 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt13) = .ok (m15, self16) rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt14) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call20) (rt21) = .ok res22 rt23) →
    (methodParts (m15) (rt23) = .ok none (rt23)) →
    (isFunction (m15) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [Val.int 1, res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt25) = .ok a27 rt26) →
    (a27 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt26) = .ok a29 rt28) →
    (∀ ctx, om.isTrue ctx (a29) (rt28) = .ok true rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "coroutines" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (g32) "_format_coroutine" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt34) = .ok a37 rt36) →
    (methodParts (a35) (rt36) = .ok none (rt36)) →
    (isFunction (a35) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (a35) (withSelf (.null) [a37]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt39) = .ok (m41, self42) rt40) →
    (∀ sv, (call38) ≠ .str sv) →
    (∀ ctx, om.format ctx (call38) .null (rt40) = .ok fmt43 rt44) →
    (methodParts (m41) (rt44) = .ok none (rt44)) →
    (isFunction (m41) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [Val.int 2, .str (String.join (([Val.str "coro=<", fmt43, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (call5) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt17 rt21 rt23 rt25 rt26 rt28 rt31 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 m18 self19 call20 res22 call24 a27 a29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt13) = .ok (m15, self16) rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt14) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call20) (rt21) = .ok res22 rt23) →
    (methodParts (m15) (rt23) = .ok none (rt23)) →
    (isFunction (m15) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [Val.int 1, res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt25) = .ok a27 rt26) →
    (a27 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt26) = .ok a29 rt28) →
    (∀ ctx, om.isTrue ctx (a29) (rt28) = .ok false rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call5) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt17 rt21 rt23 rt25 rt26 rt28 rt31 rt34 rt36 rt37 rt40 rt42 rt43 rt45 rt48 rt49 rt53 rt55 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 m18 self19 call20 res22 call24 a27 m29 self30 a32 call35 a38 g41 a44 a46 call47 m50 self51 fmt52 call54 : Val) (cv33 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt13) = .ok (m15, self16) rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt14) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call20) (rt21) = .ok res22 rt23) →
    (methodParts (m15) (rt23) = .ok none (rt23)) →
    (isFunction (m15) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [Val.int 1, res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt25) = .ok a27 rt26) →
    (a27 ≠ .none) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt26) = .ok (m29, self30) rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt28) = .ok a32 rt31) →
    (∀ ctx, om.repr ctx (a32) (rt31) = .ok (.str cv33) rt34) →
    (methodParts (m29) (rt34) = .ok none (rt34)) →
    (isFunction (m29) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [Val.int 2, .str (String.join (([Val.str "wait_for=", Val.str cv33] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.isTrue ctx (a38) (rt37) = .ok true rt40) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt40 → loadGlobal e "coroutines" r = .ok g41 { r with rt := rt42 }) →
    (∀ ctx, om.getAttr ctx (g41) "_format_coroutine" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt43) = .ok a46 rt45) →
    (methodParts (a44) (rt45) = .ok none (rt45)) →
    (isFunction (a44) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (a44) (withSelf (.null) [a46]) [] (rt45) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt48) = .ok (m50, self51) rt49) →
    (∀ sv, (call47) ≠ .str sv) →
    (∀ ctx, om.format ctx (call47) .null (rt49) = .ok fmt52 rt53) →
    (methodParts (m50) (rt53) = .ok none (rt53)) →
    (isFunction (m50) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) [Val.int 2, .str (String.join (([Val.str "coro=<", fmt52, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt53) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 62) f none rt = .ok (call5) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt17 rt21 rt23 rt25 rt26 rt28 rt31 rt34 rt36 rt37 rt40 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 m18 self19 call20 res22 call24 a27 m29 self30 a32 call35 a38 : Val) (cv33 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt13) = .ok (m15, self16) rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt14) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call20) (rt21) = .ok res22 rt23) →
    (methodParts (m15) (rt23) = .ok none (rt23)) →
    (isFunction (m15) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [Val.int 1, res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt25) = .ok a27 rt26) →
    (a27 ≠ .none) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt26) = .ok (m29, self30) rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt28) = .ok a32 rt31) →
    (∀ ctx, om.repr ctx (a32) (rt31) = .ok (.str cv33) rt34) →
    (methodParts (m29) (rt34) = .ok none (rt34)) →
    (isFunction (m29) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [Val.int 2, .str (String.join (([Val.str "wait_for=", Val.str cv33] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.isTrue ctx (a38) (rt37) = .ok false rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (call5) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt24 rt28 rt30 rt32 rt33 rt35 rt38 rt40 rt41 rt43 rt46 rt47 rt51 rt53 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m22 self23 m25 self26 call27 res29 call31 a34 a36 g39 a42 a44 call45 m48 self49 fmt50 call52 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call27) (rt28) = .ok res29 rt30) →
    (methodParts (m22) (rt30) = .ok none (rt30)) →
    (isFunction (m22) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [Val.int 1, res29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt32) = .ok a34 rt33) →
    (a34 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.isTrue ctx (a36) (rt35) = .ok true rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "coroutines" r = .ok g39 { r with rt := rt40 }) →
    (∀ ctx, om.getAttr ctx (g39) "_format_coroutine" (rt40) = .ok a42 rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt41) = .ok a44 rt43) →
    (methodParts (a42) (rt43) = .ok none (rt43)) →
    (isFunction (a42) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (a42) (withSelf (.null) [a44]) [] (rt43) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt46) = .ok (m48, self49) rt47) →
    (∀ sv, (call45) ≠ .str sv) →
    (∀ ctx, om.format ctx (call45) .null (rt47) = .ok fmt50 rt51) →
    (methodParts (m48) (rt51) = .ok none (rt51)) →
    (isFunction (m48) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) [Val.int 2, .str (String.join (([Val.str "coro=<", fmt50, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt51) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (call5) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt24 rt28 rt30 rt32 rt33 rt35 rt38 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m22 self23 m25 self26 call27 res29 call31 a34 a36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call27) (rt28) = .ok res29 rt30) →
    (methodParts (m22) (rt30) = .ok none (rt30)) →
    (isFunction (m22) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [Val.int 1, res29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt32) = .ok a34 rt33) →
    (a34 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.isTrue ctx (a36) (rt35) = .ok false rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (call5) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt24 rt28 rt30 rt32 rt33 rt35 rt38 rt41 rt43 rt44 rt47 rt49 rt50 rt52 rt55 rt56 rt60 rt62 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m22 self23 m25 self26 call27 res29 call31 a34 m36 self37 a39 call42 a45 g48 a51 a53 call54 m57 self58 fmt59 call61 : Val) (cv40 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call27) (rt28) = .ok res29 rt30) →
    (methodParts (m22) (rt30) = .ok none (rt30)) →
    (isFunction (m22) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [Val.int 1, res29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt32) = .ok a34 rt33) →
    (a34 ≠ .none) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt33) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt35) = .ok a39 rt38) →
    (∀ ctx, om.repr ctx (a39) (rt38) = .ok (.str cv40) rt41) →
    (methodParts (m36) (rt41) = .ok none (rt41)) →
    (isFunction (m36) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [Val.int 2, .str (String.join (([Val.str "wait_for=", Val.str cv40] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt43) = .ok a45 rt44) →
    (∀ ctx, om.isTrue ctx (a45) (rt44) = .ok true rt47) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt47 → loadGlobal e "coroutines" r = .ok g48 { r with rt := rt49 }) →
    (∀ ctx, om.getAttr ctx (g48) "_format_coroutine" (rt49) = .ok a51 rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt50) = .ok a53 rt52) →
    (methodParts (a51) (rt52) = .ok none (rt52)) →
    (isFunction (a51) (rt52) = .ok false (rt52)) →
    (∀ ctx, om.call ctx (a51) (withSelf (.null) [a53]) [] (rt52) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt55) = .ok (m57, self58) rt56) →
    (∀ sv, (call54) ≠ .str sv) →
    (∀ ctx, om.format ctx (call54) .null (rt56) = .ok fmt59 rt60) →
    (methodParts (m57) (rt60) = .ok none (rt60)) →
    (isFunction (m57) (rt60) = .ok false (rt60)) →
    (∀ ctx, om.call ctx (m57) (withSelf (self58) [Val.int 2, .str (String.join (([Val.str "coro=<", fmt59, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt60) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 68) f none rt = .ok (call5) { rt62 with pyRecursionRemaining := (rt62).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt24 rt28 rt30 rt32 rt33 rt35 rt38 rt41 rt43 rt44 rt47 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m22 self23 m25 self26 call27 res29 call31 a34 m36 self37 a39 call42 a45 : Val) (cv40 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt21) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call27) (rt28) = .ok res29 rt30) →
    (methodParts (m22) (rt30) = .ok none (rt30)) →
    (isFunction (m22) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [Val.int 1, res29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt32) = .ok a34 rt33) →
    (a34 ≠ .none) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt33) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt35) = .ok a39 rt38) →
    (∀ ctx, om.repr ctx (a39) (rt38) = .ok (.str cv40) rt41) →
    (methodParts (m36) (rt41) = .ok none (rt41)) →
    (isFunction (m36) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [Val.int 2, .str (String.join (([Val.str "wait_for=", Val.str cv40] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt43) = .ok a45 rt44) →
    (∀ ctx, om.isTrue ctx (a45) (rt44) = .ok false rt47) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (call5) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt22 rt25 rt29 rt31 rt33 rt34 rt36 rt39 rt41 rt42 rt44 rt47 rt48 rt52 rt54 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m23 self24 m26 self27 call28 res30 call32 a35 a37 g40 a43 a45 call46 m49 self50 fmt51 call53 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ ctx, om.setItem ctx (call5) (Val.int 0) (.str "cancelling") (rt20) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt21) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt22) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call28) (rt29) = .ok res30 rt31) →
    (methodParts (m23) (rt31) = .ok none (rt31)) →
    (isFunction (m23) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [Val.int 1, res30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt33) = .ok a35 rt34) →
    (a35 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.isTrue ctx (a37) (rt36) = .ok true rt39) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "coroutines" r = .ok g40 { r with rt := rt41 }) →
    (∀ ctx, om.getAttr ctx (g40) "_format_coroutine" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt42) = .ok a45 rt44) →
    (methodParts (a43) (rt44) = .ok none (rt44)) →
    (isFunction (a43) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (a43) (withSelf (.null) [a45]) [] (rt44) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt47) = .ok (m49, self50) rt48) →
    (∀ sv, (call46) ≠ .str sv) →
    (∀ ctx, om.format ctx (call46) .null (rt48) = .ok fmt51 rt52) →
    (methodParts (m49) (rt52) = .ok none (rt52)) →
    (isFunction (m49) (rt52) = .ok false (rt52)) →
    (∀ ctx, om.call ctx (m49) (withSelf (self50) [Val.int 2, .str (String.join (([Val.str "coro=<", fmt51, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt52) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 61) f none rt = .ok (call5) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt22 rt25 rt29 rt31 rt33 rt34 rt36 rt39 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m23 self24 m26 self27 call28 res30 call32 a35 a37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ ctx, om.setItem ctx (call5) (Val.int 0) (.str "cancelling") (rt20) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt21) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt22) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call28) (rt29) = .ok res30 rt31) →
    (methodParts (m23) (rt31) = .ok none (rt31)) →
    (isFunction (m23) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [Val.int 1, res30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt33) = .ok a35 rt34) →
    (a35 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.isTrue ctx (a37) (rt36) = .ok false rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (call5) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt22 rt25 rt29 rt31 rt33 rt34 rt36 rt39 rt42 rt44 rt45 rt48 rt50 rt51 rt53 rt56 rt57 rt61 rt63 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m23 self24 m26 self27 call28 res30 call32 a35 m37 self38 a40 call43 a46 g49 a52 a54 call55 m58 self59 fmt60 call62 : Val) (cv41 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ ctx, om.setItem ctx (call5) (Val.int 0) (.str "cancelling") (rt20) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt21) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt22) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call28) (rt29) = .ok res30 rt31) →
    (methodParts (m23) (rt31) = .ok none (rt31)) →
    (isFunction (m23) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [Val.int 1, res30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt33) = .ok a35 rt34) →
    (a35 ≠ .none) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt34) = .ok (m37, self38) rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt36) = .ok a40 rt39) →
    (∀ ctx, om.repr ctx (a40) (rt39) = .ok (.str cv41) rt42) →
    (methodParts (m37) (rt42) = .ok none (rt42)) →
    (isFunction (m37) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [Val.int 2, .str (String.join (([Val.str "wait_for=", Val.str cv41] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.isTrue ctx (a46) (rt45) = .ok true rt48) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "coroutines" r = .ok g49 { r with rt := rt50 }) →
    (∀ ctx, om.getAttr ctx (g49) "_format_coroutine" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt51) = .ok a54 rt53) →
    (methodParts (a52) (rt53) = .ok none (rt53)) →
    (isFunction (a52) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (a52) (withSelf (.null) [a54]) [] (rt53) = .ok call55 rt56) →
    (rt56.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt56) = .ok (m58, self59) rt57) →
    (∀ sv, (call55) ≠ .str sv) →
    (∀ ctx, om.format ctx (call55) .null (rt57) = .ok fmt60 rt61) →
    (methodParts (m58) (rt61) = .ok none (rt61)) →
    (isFunction (m58) (rt61) = .ok false (rt61)) →
    (∀ ctx, om.call ctx (m58) (withSelf (self59) [Val.int 2, .str (String.join (([Val.str "coro=<", fmt60, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt61) = .ok call62 rt63) →
    (rt63.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 73) f none rt = .ok (call5) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt13 rt14 rt18 rt20 rt21 rt22 rt25 rt29 rt31 rt33 rt34 rt36 rt39 rt42 rt44 rt45 rt48 : Rt) (g1 a4 arg0 call5 m8 self9 call10 m15 self16 call17 m23 self24 m26 self27 call28 res30 call32 a35 m37 self38 a40 call43 a46 : Val) (cv41 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_base_tasks_py__task_repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "base_futures" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_future_repr_info" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "cancelling" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "done" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ ctx, om.setItem ctx (call5) (Val.int 0) (.str "cancelling") (rt20) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt21) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getMethod ctx (arg0) "get_name" (rt22) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "name=%r") (call28) (rt29) = .ok res30 rt31) →
    (methodParts (m23) (rt31) = .ok none (rt31)) →
    (isFunction (m23) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [Val.int 1, res30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt33) = .ok a35 rt34) →
    (a35 ≠ .none) →
    (∀ ctx, om.getMethod ctx (call5) "insert" (rt34) = .ok (m37, self38) rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_fut_waiter" (rt36) = .ok a40 rt39) →
    (∀ ctx, om.repr ctx (a40) (rt39) = .ok (.str cv41) rt42) →
    (methodParts (m37) (rt42) = .ok none (rt42)) →
    (isFunction (m37) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [Val.int 2, .str (String.join (([Val.str "wait_for=", Val.str cv41] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_coro" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.isTrue ctx (a46) (rt45) = .ok false rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 55) f none rt = .ok (call5) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_base_tasks_py__task_repr_info_wp : w17p_Lib_asyncio_base_tasks_py__task_repr_info_spec := by
  unfold w17p_Lib_asyncio_base_tasks_py__task_repr_info_spec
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
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py_Handle___init___code : Code :=
{
  name := "__init__"
  qualname := "Handle.__init__"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["contextvars", "copy_context", "_context", "_loop", "_callback", "_args", "_cancelled", "_repr", "get_debug", "format_helpers", "extract_stack", "sys", "_getframe", "_source_traceback"]
  localsplusnames := #["self", "callback", "args", "loop", "context"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py_Handle___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[4]? = some arg4 →
    (arg4 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "contextvars" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg4 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[4]? = some arg4 →
    (arg4 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 28 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt15 rt19 rt21 rt23 rt24 rt27 rt28 rt31 rt33 rt34 : Rt) (arg4 g1 a4 call5 arg0 arg3 arg1 arg2 a14 m16 self17 call18 g22 a25 g26 a29 call30 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle___init___code) →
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
    (arg4 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "contextvars" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "copy_context" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call5) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (arg3) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_callback" (arg1) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_args" (arg2) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancelled" (.bool false) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_repr" (.none) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "get_debug" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok true rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "format_helpers" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (g22) "extract_stack" (rt23) = .ok a25 rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "sys" r = .ok g26 { r with rt := rt27 }) →
    (∀ ctx, om.getAttr ctx (g26) "_getframe" (rt27) = .ok a29 rt28) →
    (methodParts (a29) (rt28) = .ok none (rt28)) →
    (isFunction (a29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a29) (withSelf (.null) [Val.int 1]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (methodParts (a25) (rt31) = .ok none (rt31)) →
    (isFunction (a25) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (a25) (withSelf (.null) [call30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_source_traceback" (call32) (rt33) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt8 rt9 rt10 rt11 rt12 rt13 rt15 rt19 rt21 rt22 : Rt) (arg4 g1 a4 call5 arg0 arg3 arg1 arg2 a14 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle___init___code) →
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
    (arg4 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "contextvars" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "copy_context" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call5) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (arg3) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_callback" (arg1) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_args" (arg2) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancelled" (.bool false) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_repr" (.none) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "get_debug" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok false rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_source_traceback" (.none) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 rt13 rt15 rt17 rt18 rt21 rt22 rt25 rt27 rt28 : Rt) (arg4 arg0 arg3 arg1 arg2 a8 m10 self11 call12 g16 a19 g20 a23 call24 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle___init___code) →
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
    (arg4 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (arg3) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_callback" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_args" (arg2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancelled" (.bool false) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_repr" (.none) (rt5) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "get_debug" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "format_helpers" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "extract_stack" (rt17) = .ok a19 rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "sys" r = .ok g20 { r with rt := rt21 }) →
    (∀ ctx, om.getAttr ctx (g20) "_getframe" (rt21) = .ok a23 rt22) →
    (methodParts (a23) (rt22) = .ok none (rt22)) →
    (isFunction (a23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (a23) (withSelf (.null) [Val.int 1]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (a19) (rt25) = .ok none (rt25)) →
    (isFunction (a19) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a19) (withSelf (.null) [call24]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_source_traceback" (call26) (rt27) = .ok () rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt9 rt13 rt15 rt16 : Rt) (arg4 arg0 arg3 arg1 arg2 a8 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle___init___code) →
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
    (arg4 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (arg3) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_callback" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_args" (arg2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_cancelled" (.bool false) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_repr" (.none) (rt5) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "get_debug" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_source_traceback" (.none) (rt15) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py_Handle___init___wp : w17p_Lib_asyncio_events_py_Handle___init___spec := by
  unfold w17p_Lib_asyncio_events_py_Handle___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py_Handle__repr_info_code (k_1 : Val) : Code :=
{
  name := "_repr_info"
  qualname := "Handle._repr_info"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "cancelled", k_1, .str "created at ", .str ":"]
  names := #["__class__", "__name__", "_cancelled", "append", "_callback", "format_helpers", "_format_callback_source", "_args", "_loop", "get_debug", "_source_traceback"]
  localsplusnames := #["self", "info", "frame"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 85 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py_Handle__repr_info_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt13 rt14 rt16 rt19 rt20 rt23 rt24 rt28 rt30 rt32 rt34 rt36 : Rt) (k_1 arg0 a2 a4 a6 m10 self11 call12 a15 a17 a21 res22 m25 self26 res27 fmt29 res31 fmt33 call35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "cancelled"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt13) = .ok a15 rt14) →
    (a15 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt14) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok true rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.binaryOp ctx 26 (a21) (.int (-1)) (rt20) = .ok res22 rt23) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt23) = .ok (m25, self26) rt24) →
    (∀ ctx, om.binaryOp ctx 26 (res22) (Val.int 0) (rt24) = .ok res27 rt28) →
    (∀ sv, (res27) ≠ .str sv) →
    (∀ ctx, om.format ctx (res27) .null (rt28) = .ok fmt29 rt30) →
    (∀ ctx, om.binaryOp ctx 26 (res22) (Val.int 1) (rt30) = .ok res31 rt32) →
    (∀ sv, (res31) ≠ .str sv) →
    (∀ ctx, om.format ctx (res31) .null (rt32) = .ok fmt33 rt34) →
    (methodParts (m25) (rt34) = .ok none (rt34)) →
    (isFunction (m25) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [.str (String.join (([Val.str "created at ", fmt29, Val.str ":", fmt33] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.ref (rt3).heap.size) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt13 rt14 rt16 rt19 : Rt) (k_1 arg0 a2 a4 a6 m10 self11 call12 a15 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "cancelled"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt13) = .ok a15 rt14) →
    (a15 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt14) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok false rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.ref (rt3).heap.size) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt13 rt14 rt16 rt20 rt21 rt23 rt25 rt27 rt29 rt33 rt36 rt38 rt39 rt42 rt43 rt46 rt47 rt51 rt53 rt55 rt57 rt59 : Rt) (k_1 arg0 a2 a4 a6 m10 self11 call12 a15 m17 self18 g19 a22 a24 a26 a28 m30 self31 call32 callkw35 call37 a40 a44 res45 m48 self49 res50 fmt52 res54 fmt56 call58 : Val) (kw34 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "cancelled"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt13) = .ok a15 rt14) →
    (a15 ≠ .none) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt14) = .ok (m17, self18) rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "format_helpers" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (g19) "_format_callback_source" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "_args" (rt23) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "get_debug" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (kwNames (k_1) (rt33) = .ok kw34 (rt33)) →
    (methodParts (a22) (rt33) = .ok none (rt33)) →
    (isFunction (a22) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (a22) (withSelf (.null) [a24, a26, call32]) kw34 (rt33) = .ok callkw35 rt36) →
    (rt36.pendingExc = .null) →
    (methodParts (m17) (rt36) = .ok none (rt36)) →
    (isFunction (m17) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [callkw35]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.isTrue ctx (a40) (rt39) = .ok true rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.binaryOp ctx 26 (a44) (.int (-1)) (rt43) = .ok res45 rt46) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt46) = .ok (m48, self49) rt47) →
    (∀ ctx, om.binaryOp ctx 26 (res45) (Val.int 0) (rt47) = .ok res50 rt51) →
    (∀ sv, (res50) ≠ .str sv) →
    (∀ ctx, om.format ctx (res50) .null (rt51) = .ok fmt52 rt53) →
    (∀ ctx, om.binaryOp ctx 26 (res45) (Val.int 1) (rt53) = .ok res54 rt55) →
    (∀ sv, (res54) ≠ .str sv) →
    (∀ ctx, om.format ctx (res54) .null (rt55) = .ok fmt56 rt57) →
    (methodParts (m48) (rt57) = .ok none (rt57)) →
    (isFunction (m48) (rt57) = .ok false (rt57)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) [.str (String.join (([Val.str "created at ", fmt52, Val.str ":", fmt56] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt57) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 65) f none rt = .ok (.ref (rt3).heap.size) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt13 rt14 rt16 rt20 rt21 rt23 rt25 rt27 rt29 rt33 rt36 rt38 rt39 rt42 : Rt) (k_1 arg0 a2 a4 a6 m10 self11 call12 a15 m17 self18 g19 a22 a24 a26 a28 m30 self31 call32 callkw35 call37 a40 : Val) (kw34 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "cancelled"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt13) = .ok a15 rt14) →
    (a15 ≠ .none) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt14) = .ok (m17, self18) rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "format_helpers" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (g19) "_format_callback_source" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "_args" (rt23) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "get_debug" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (kwNames (k_1) (rt33) = .ok kw34 (rt33)) →
    (methodParts (a22) (rt33) = .ok none (rt33)) →
    (isFunction (a22) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (a22) (withSelf (.null) [a24, a26, call32]) kw34 (rt33) = .ok callkw35 rt36) →
    (rt36.pendingExc = .null) →
    (methodParts (m17) (rt36) = .ok none (rt36)) →
    (isFunction (m17) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [callkw35]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.isTrue ctx (a40) (rt39) = .ok false rt42) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.ref (rt3).heap.size) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt11 rt14 rt15 rt18 rt19 rt23 rt25 rt27 rt29 rt31 : Rt) (k_1 arg0 a2 a4 a6 a10 a12 a16 res17 m20 self21 res22 fmt24 res26 fmt28 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok true rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.binaryOp ctx 26 (a16) (.int (-1)) (rt15) = .ok res17 rt18) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.binaryOp ctx 26 (res17) (Val.int 0) (rt19) = .ok res22 rt23) →
    (∀ sv, (res22) ≠ .str sv) →
    (∀ ctx, om.format ctx (res22) .null (rt23) = .ok fmt24 rt25) →
    (∀ ctx, om.binaryOp ctx 26 (res17) (Val.int 1) (rt25) = .ok res26 rt27) →
    (∀ sv, (res26) ≠ .str sv) →
    (∀ ctx, om.format ctx (res26) .null (rt27) = .ok fmt28 rt29) →
    (methodParts (m20) (rt29) = .ok none (rt29)) →
    (isFunction (m20) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [.str (String.join (([Val.str "created at ", fmt24, Val.str ":", fmt28] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.ref (rt3).heap.size) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt11 rt14 : Rt) (k_1 arg0 a2 a4 a6 a10 a12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.isTrue ctx (a12) (rt11) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.ref (rt3).heap.size) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt11 rt15 rt16 rt18 rt20 rt22 rt24 rt28 rt31 rt33 rt34 rt37 rt38 rt41 rt42 rt46 rt48 rt50 rt52 rt54 : Rt) (k_1 arg0 a2 a4 a6 a10 m12 self13 g14 a17 a19 a21 a23 m25 self26 call27 callkw30 call32 a35 a39 res40 m43 self44 res45 fmt47 res49 fmt51 call53 : Val) (kw29 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt8) = .ok a10 rt9) →
    (a10 ≠ .none) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "format_helpers" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "_format_callback_source" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_args" (rt18) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "get_debug" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (kwNames (k_1) (rt28) = .ok kw29 (rt28)) →
    (methodParts (a17) (rt28) = .ok none (rt28)) →
    (isFunction (a17) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a17) (withSelf (.null) [a19, a21, call27]) kw29 (rt28) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (methodParts (m12) (rt31) = .ok none (rt31)) →
    (isFunction (m12) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [callkw30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.isTrue ctx (a35) (rt34) = .ok true rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt37) = .ok a39 rt38) →
    (∀ ctx, om.binaryOp ctx 26 (a39) (.int (-1)) (rt38) = .ok res40 rt41) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt41) = .ok (m43, self44) rt42) →
    (∀ ctx, om.binaryOp ctx 26 (res40) (Val.int 0) (rt42) = .ok res45 rt46) →
    (∀ sv, (res45) ≠ .str sv) →
    (∀ ctx, om.format ctx (res45) .null (rt46) = .ok fmt47 rt48) →
    (∀ ctx, om.binaryOp ctx 26 (res40) (Val.int 1) (rt48) = .ok res49 rt50) →
    (∀ sv, (res49) ≠ .str sv) →
    (∀ ctx, om.format ctx (res49) .null (rt50) = .ok fmt51 rt52) →
    (methodParts (m43) (rt52) = .ok none (rt52)) →
    (isFunction (m43) (rt52) = .ok false (rt52)) →
    (∀ ctx, om.call ctx (m43) (withSelf (self44) [.str (String.join (([Val.str "created at ", fmt47, Val.str ":", fmt51] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt52) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.ref (rt3).heap.size) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt11 rt15 rt16 rt18 rt20 rt22 rt24 rt28 rt31 rt33 rt34 rt37 : Rt) (k_1 arg0 a2 a4 a6 a10 m12 self13 g14 a17 a19 a21 a23 m25 self26 call27 callkw30 call32 a35 : Val) (kw29 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_Handle__repr_info_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt3 with heap := (rt3).heap.push (.list ([a4] : List Val).toArray) }) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt8) = .ok a10 rt9) →
    (a10 ≠ .none) →
    (∀ ctx, om.getMethod ctx (.ref (rt3).heap.size) "append" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "format_helpers" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "_format_callback_source" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_callback" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_args" (rt18) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "get_debug" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (kwNames (k_1) (rt28) = .ok kw29 (rt28)) →
    (methodParts (a17) (rt28) = .ok none (rt28)) →
    (isFunction (a17) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (a17) (withSelf (.null) [a19, a21, call27]) kw29 (rt28) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (methodParts (m12) (rt31) = .ok none (rt31)) →
    (isFunction (m12) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [callkw30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.isTrue ctx (a35) (rt34) = .ok false rt37) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.ref (rt3).heap.size) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py_Handle__repr_info_wp : w17p_Lib_asyncio_events_py_Handle__repr_info_spec := by
  unfold w17p_Lib_asyncio_events_py_Handle__repr_info_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_code : Code :=
{
  name := "_run"
  qualname := "_ThreadSafeHandle._run"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 1
  stacksize := 7
  consts := #[.none]
  names := #["_lock", "_cancelled", "super", "_run"]
  localsplusnames := #["self", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[151, 20, 65, 13, 5, 181, 13, 65, 13, 5, 193, 13, 11, 65, 30, 9]
}

def w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt10 rt12 rt13 rt16 rt18 : Rt) (cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 a14 call17 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a4 rt3) →
    (∀ ctx, om.lookupSpecial ctx (a4) (specialName 1) (rt3) = .ok (some (sm5, sself6)) rt7) →
    (∀ ctx, om.lookupSpecial ctx (a4) (specialName 0) (rt7) = .ok (some (sm8, sself9)) rt10) →
    (methodParts (sm8) (rt10) = .ok none (rt10)) →
    (isFunction (sm8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sm8) (withSelf (sself9) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (methodParts (sm5) (rt16) = .ok none (rt16)) →
    (isFunction (sm5) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm5) (withSelf (sself6) [.none, .none, .none]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt10 rt12 rt13 rt16 rt18 rt20 rt22 rt24 rt26 rt28 : Rt) (cf2 arg0 a4 sm5 sself6 sm8 sself9 call11 a14 g17 dv19 sup21 sa23 call25 call27 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_lock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a4 rt3) →
    (∀ ctx, om.lookupSpecial ctx (a4) (specialName 1) (rt3) = .ok (some (sm5, sself6)) rt7) →
    (∀ ctx, om.lookupSpecial ctx (a4) (specialName 0) (rt7) = .ok (some (sm8, sself9)) rt10) →
    (methodParts (sm8) (rt10) = .ok none (rt10)) →
    (isFunction (sm8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sm8) (withSelf (sself9) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "super" r = .ok g17 { r with rt := rt18 }) →
    (cellGet (cf2) (rt18) = .ok dv19 rt20) →
    (dv19 ≠ .null) →
    (∀ ctx, om.call ctx (g17) (if (13 &&& 2 != 0) || (g17 == .cls "super") then [dv19, arg0] else []) [] (rt20) = .ok sup21 rt22) →
    (∀ ctx, om.getAttr ctx (sup21) "_run" (rt22) = .ok sa23 rt24) →
    (methodParts (sa23) (rt24) = .ok none (rt24)) →
    (isFunction (sa23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (sa23) (withSelf (.null) []) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (methodParts (sm5) (rt26) = .ok none (rt26)) →
    (isFunction (sm5) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (sm5) (withSelf (sself6) [.none, .none, .none]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call25) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_wp : w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_spec := by
  unfold w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py_TimerHandle___init___code : Code :=
{
  name := "__init__"
  qualname := "TimerHandle.__init__"
  flags := 134217731
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 1
  stacksize := 6
  consts := #[.int (1)]
  names := #["super", "__init__", "_source_traceback", "_when", "_scheduled"]
  localsplusnames := #["self", "when", "callback", "args", "loop", "context", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py_TimerHandle___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt19 rt20 rt21 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg2 arg3 arg4 arg5 call11 a14 a18 arg1 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg2, arg3, arg4, arg5]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.delItem ctx (a18) (.int (-1)) (rt17) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_when" (arg1) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_scheduled" (.bool false) (rt20) = .ok () rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt18 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg2 arg3 arg4 arg5 call11 a14 arg1 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (6 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg2, arg3, arg4, arg5]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_source_traceback" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "_when" (arg1) (rt16) = .ok () rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "_scheduled" (.bool false) (rt17) = .ok () rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py_TimerHandle___init___wp : w17p_Lib_asyncio_events_py_TimerHandle___init___spec := by
  unfold w17p_Lib_asyncio_events_py_TimerHandle___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py_TimerHandle__repr_info_code : Code :=
{
  name := "_repr_info"
  qualname := "TimerHandle._repr_info"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.int (2), .str "when="]
  names := #["super", "_repr_info", "_cancelled", "insert", "_when"]
  localsplusnames := #["self", "info", "pos", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py_TimerHandle__repr_info_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle__repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt23 rt25 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 call11 a14 m18 self19 a21 fmt22 call24 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle__repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "_repr_info" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call11) "insert" (rt16) = .ok (m18, self19) rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_when" (rt17) = .ok a21 rt20) →
    (∀ sv, (a21) ≠ .str sv) →
    (∀ ctx, om.format ctx (a21) .null (rt20) = .ok fmt22 rt23) →
    (methodParts (m18) (rt23) = .ok none (rt23)) →
    (isFunction (m18) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [Val.int 2, .str (String.join (([Val.str "when=", fmt22] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call11) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt23 rt25 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 call11 a14 m18 self19 a21 fmt22 call24 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle__repr_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "_repr_info" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call11) "insert" (rt16) = .ok (m18, self19) rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_when" (rt17) = .ok a21 rt20) →
    (∀ sv, (a21) ≠ .str sv) →
    (∀ ctx, om.format ctx (a21) .null (rt20) = .ok fmt22 rt23) →
    (methodParts (m18) (rt23) = .ok none (rt23)) →
    (isFunction (m18) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [Val.int 1, .str (String.join (([Val.str "when=", fmt22] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call11) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py_TimerHandle__repr_info_wp : w17p_Lib_asyncio_events_py_TimerHandle__repr_info_spec := by
  unfold w17p_Lib_asyncio_events_py_TimerHandle__repr_info_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py_TimerHandle_cancel_code : Code :=
{
  name := "cancel"
  qualname := "TimerHandle.cancel"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.none]
  names := #["_cancelled", "_loop", "_timer_handle_cancelled", "super", "cancel"]
  localsplusnames := #["self", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py_TimerHandle_cancel_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (cf2 arg0 a4 g7 dv9 sup11 sa13 call15 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "super" r = .ok g7 { r with rt := rt8 }) →
    (cellGet (cf2) (rt8) = .ok dv9 rt10) →
    (dv9 ≠ .null) →
    (∀ ctx, om.call ctx (g7) (if (17 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else []) [] (rt10) = .ok sup11 rt12) →
    (∀ ctx, om.getAttr ctx (sup11) "cancel" (rt12) = .ok sa13 rt14) →
    (methodParts (sa13) (rt14) = .ok none (rt14)) →
    (isFunction (sa13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (sa13) (withSelf (.null) []) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt7 rt9 rt13 rt15 rt17 rt19 rt21 rt23 : Rt) (cf2 arg0 a4 a8 m10 self11 call12 g14 dv16 sup18 sa20 call22 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_TimerHandle_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cancelled" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "_timer_handle_cancelled" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg0]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "super" r = .ok g14 { r with rt := rt15 }) →
    (cellGet (cf2) (rt15) = .ok dv16 rt17) →
    (dv16 ≠ .null) →
    (∀ ctx, om.call ctx (g14) (if (17 &&& 2 != 0) || (g14 == .cls "super") then [dv16, arg0] else []) [] (rt17) = .ok sup18 rt19) →
    (∀ ctx, om.getAttr ctx (sup18) "cancel" (rt19) = .ok sa20 rt21) →
    (methodParts (sa20) (rt21) = .ok none (rt21)) →
    (isFunction (sa20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sa20) (withSelf (.null) []) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py_TimerHandle_cancel_wp : w17p_Lib_asyncio_events_py_TimerHandle_cancel_spec := by
  unfold w17p_Lib_asyncio_events_py_TimerHandle_cancel_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_code : Code :=
{
  name := "set_event_loop"
  qualname := "_BaseDefaultEventLoopPolicy.set_event_loop"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Set the event loop.", .str "loop must be an instance of AbstractEventLoop or None, not '", .str "'"]
  names := #["isinstance", "AbstractEventLoop", "TypeError", "type", "__name__", "_local", "_loop"]
  localsplusnames := #["self", "loop"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_local" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 63 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 : Rt) (arg1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_local" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (a2) "_loop" (arg1) (rt1) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 : Rt) (arg1 g1 g3 call5 arg0 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "AbstractEventLoop" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_local" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (a10) "_loop" (arg1) (rt9) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt20 rt22 : Rt) (arg1 g1 g3 call5 g9 g11 call13 a16 fmt17 call19 ev21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "AbstractEventLoop" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "TypeError" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "type" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call13) "__name__" (rt14) = .ok a16 rt15) →
    (∀ sv, (a16) ≠ .str sv) →
    (∀ ctx, om.format ctx (a16) .null (rt15) = .ok fmt17 rt18) →
    (methodParts (g9) (rt18) = .ok none (rt18)) →
    (isFunction (g9) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str (String.join (([Val.str "loop must be an instance of AbstractEventLoop or None, not '", fmt17, Val.str "'"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call19) (Val.null) (rt20) = .error (.exc ev21) rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev21)) (excFinalRt P { f with instrPtr := 61 } (ev21) (rt22)))

theorem w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_wp : w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_spec := by
  unfold w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py__init_event_loop_policy_code (k_2 : Val) : Code :=
{
  name := "_init_event_loop_policy"
  qualname := "_init_event_loop_policy"
  flags := 3
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none, .str "win32", k_2]
  names := #["_lock", "_event_loop_policy", "sys", "platform", "windows_events", "_DefaultEventLoopPolicy", "unix_events"]
  localsplusnames := #["_DefaultEventLoopPolicy"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .IMPORT_NAME, arg := 18 }, { op := .IMPORT_FROM, arg := 5 }, { op := .STORE_FAST, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .IMPORT_NAME, arg := 26 }, { op := .IMPORT_FROM, arg := 5 }, { op := .STORE_FAST, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_GLOBAL, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[144, 50, 65, 12, 5, 193, 12, 11, 65, 29, 9]
}

def w17p_Lib_asyncio_events_py__init_event_loop_policy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__init_event_loop_policy_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt8 rt10 rt12 rt14 : Rt) (k_2 g1 sm3 sself4 sm6 sself7 call9 g11 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__init_event_loop_policy_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_lock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 1) (rt2) = .ok (some (sm3, sself4)) rt5) →
    (∀ ctx, om.lookupSpecial ctx (g1) (specialName 0) (rt5) = .ok (some (sm6, sself7)) rt8) →
    (methodParts (sm6) (rt8) = .ok none (rt8)) →
    (isFunction (sm6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (sm6) (withSelf (sself7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_event_loop_policy" r = .ok g11 { r with rt := rt12 }) →
    (g11 ≠ .none) →
    (methodParts (sm3) (rt12) = .ok none (rt12)) →
    (isFunction (sm3) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm3) (withSelf (sself4) [.none, .none, .none]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py__init_event_loop_policy_wp : w17p_Lib_asyncio_events_py__init_event_loop_policy_spec := by
  unfold w17p_Lib_asyncio_events_py__init_event_loop_policy_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py__set_event_loop_policy_code : Code :=
{
  name := "_set_event_loop_policy"
  qualname := "_set_event_loop_policy"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Set the current event loop policy.\n\nIf policy is None, the default policy is restored.", .str "policy must be an instance of AbstractEventLoopPolicy or None, not '", .str "'"]
  names := #["isinstance", "_AbstractEventLoopPolicy", "TypeError", "type", "__name__", "_event_loop_policy"]
  localsplusnames := #["policy"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_GLOBAL, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py__set_event_loop_policy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__set_event_loop_policy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (arg0 = .none) →
    ((dictSetStr f.globals "_event_loop_policy" (arg0) : RM Unit) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__set_event_loop_policy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (arg0 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 : Rt) (arg0 g1 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__set_event_loop_policy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (arg0 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_AbstractEventLoopPolicy" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    ((dictSetStr f.globals "_event_loop_policy" (arg0) : RM Unit) (rt8) = .ok () rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt20 rt22 : Rt) (arg0 g1 g3 call5 g9 g11 call13 a16 fmt17 call19 ev21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py__set_event_loop_policy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (arg0 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_AbstractEventLoopPolicy" r = .ok g3 { r with rt := rt4 }) →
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
    (∀ ctx, om.getAttr ctx (call13) "__name__" (rt14) = .ok a16 rt15) →
    (∀ sv, (a16) ≠ .str sv) →
    (∀ ctx, om.format ctx (a16) .null (rt15) = .ok fmt17 rt18) →
    (methodParts (g9) (rt18) = .ok none (rt18)) →
    (isFunction (g9) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str (String.join (([Val.str "policy must be an instance of AbstractEventLoopPolicy or None, not '", fmt17, Val.str "'"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call19) (Val.null) (rt20) = .error (.exc ev21) rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev21)) (excFinalRt P { f with instrPtr := 61 } (ev21) (rt22)))

theorem w17p_Lib_asyncio_events_py__set_event_loop_policy_wp : w17p_Lib_asyncio_events_py__set_event_loop_policy_spec := by
  unfold w17p_Lib_asyncio_events_py__set_event_loop_policy_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_events_py_on_fork_code : Code :=
{
  name := "on_fork"
  qualname := "on_fork"
  flags := 3
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 0
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_event_loop_policy", "_BaseDefaultEventLoopPolicy", "_Local", "_local", "_set_running_loop", "signal", "set_wakeup_fd"]
  localsplusnames := #[]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_events_py_on_fork_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_on_fork_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_event_loop_policy" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 : Rt) (g1 g3 call5 g7 a10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_on_fork_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_event_loop_policy" r = .ok g1 { r with rt := rt2 }) →
    (g1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_set_running_loop" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [.none]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "signal" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "set_wakeup_fd" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [.int (-1)]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 rt12 rt14 rt16 rt18 rt19 rt22 : Rt) (g1 g3 m6 self7 call8 g10 g13 call15 g17 a20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_events_py_on_fork_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_event_loop_policy" r = .ok g1 { r with rt := rt2 }) →
    (g1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_BaseDefaultEventLoopPolicy" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "_Local" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_event_loop_policy" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.setAttr ctx (g10) "_local" (call8) (rt11) = .ok () rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_set_running_loop" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.none]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "signal" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "set_wakeup_fd" (rt18) = .ok a20 rt19) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [.int (-1)]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_events_py_on_fork_wp : w17p_Lib_asyncio_events_py_on_fork_spec := by
  unfold w17p_Lib_asyncio_events_py_on_fork_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_format_helpers_py__get_function_source_code : Code :=
{
  name := "_get_function_source"
  qualname := "_get_function_source"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["inspect", "unwrap", "isfunction", "__code__", "co_filename", "co_firstlineno", "isinstance", "functools", "partial", "_get_function_source", "func", "partialmethod"]
  localsplusnames := #["func", "code"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_format_helpers_py__get_function_source_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__get_function_source_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "inspect" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt15 rt17 rt19 : Rt) (g1 a4 arg0 call5 g7 a10 call11 a16 a18 a20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__get_function_source_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "inspect" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "unwrap" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "inspect" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "isfunction" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ ctx, om.getAttr ctx (call5) "__code__" (rt14) = .ok a16 rt15) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (a16) "co_filename" (rt15) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (a16) "co_firstlineno" (rt17) = .ok a20 rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.ref (rt19).heap.size) { { rt19 with heap := (rt19).heap.push (.tuple ([a18, a20] : List Val).toArray) } with pyRecursionRemaining := ({ rt19 with heap := (rt19).heap.push (.tuple ([a18, a20] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt27 rt30 : Rt) (g1 a4 arg0 call5 g7 a10 call11 g15 g17 a20 call21 g25 a28 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__get_function_source_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "inspect" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "unwrap" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "inspect" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "isfunction" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "functools" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "partial" (rt18) = .ok a20 rt19) →
    (methodParts (g15) (rt19) = .ok none (rt19)) →
    (isFunction (g15) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call5, a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok true rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_get_function_source" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.getAttr ctx (call5) "func" (rt26) = .ok a28 rt27) →
    (methodParts (g25) (rt27) = .ok none (rt27)) →
    (isFunction (g25) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [a28]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (call29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt29 rt32 rt34 rt36 rt37 rt40 : Rt) (g1 a4 arg0 call5 g7 a10 call11 g15 g17 a20 call21 g25 g27 a30 call31 g35 a38 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__get_function_source_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "inspect" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "unwrap" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "inspect" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "isfunction" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "functools" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "partial" (rt18) = .ok a20 rt19) →
    (methodParts (g15) (rt19) = .ok none (rt19)) →
    (isFunction (g15) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call5, a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "isinstance" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "functools" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "partialmethod" (rt28) = .ok a30 rt29) →
    (methodParts (g25) (rt29) = .ok none (rt29)) →
    (isFunction (g25) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [call5, a30]) [] (rt29) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok true rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "_get_function_source" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (call5) "func" (rt36) = .ok a38 rt37) →
    (methodParts (g35) (rt37) = .ok none (rt37)) →
    (isFunction (g35) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) [a38]) [] (rt37) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call39) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 rt28 rt29 rt32 rt34 : Rt) (g1 a4 arg0 call5 g7 a10 call11 g15 g17 a20 call21 g25 g27 a30 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__get_function_source_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "inspect" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "unwrap" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "inspect" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "isfunction" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "functools" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "partial" (rt18) = .ok a20 rt19) →
    (methodParts (g15) (rt19) = .ok none (rt19)) →
    (isFunction (g15) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [call5, a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "isinstance" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "functools" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "partialmethod" (rt28) = .ok a30 rt29) →
    (methodParts (g25) (rt29) = .ok none (rt29)) →
    (isFunction (g25) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [call5, a30]) [] (rt29) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok false rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_format_helpers_py__get_function_source_wp : w17p_Lib_asyncio_format_helpers_py__get_function_source_spec := by
  unfold w17p_Lib_asyncio_format_helpers_py__get_function_source_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_format_helpers_py__format_callback_source_code (k_1 : Val) : Code :=
{
  name := "_format_callback_source"
  qualname := "_format_callback_source"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none, k_1, .str " at ", .str ":"]
  names := #["_format_callback", "_get_function_source"]
  localsplusnames := #["func", "args", "debug", "func_repr", "source"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_format_helpers_py__format_callback_source_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__format_callback_source_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_format_callback" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 : Rt) (k_1 g1 arg0 arg1 arg2 callkw4 g6 call8 res12 fmt14 res16 fmt18 res20 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__format_callback_source_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_format_callback" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, .none, arg2]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_get_function_source" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (g6) (rt7) = .ok none (rt7)) →
    (isFunction (g6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg0]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    (∀ ctx, om.binaryOp ctx 26 (call8) (Val.int 0) (rt11) = .ok res12 rt13) →
    (∀ sv, (res12) ≠ .str sv) →
    (∀ ctx, om.format ctx (res12) .null (rt13) = .ok fmt14 rt15) →
    (∀ ctx, om.binaryOp ctx 26 (call8) (Val.int 1) (rt15) = .ok res16 rt17) →
    (∀ sv, (res16) ≠ .str sv) →
    (∀ ctx, om.format ctx (res16) .null (rt17) = .ok fmt18 rt19) →
    (∀ ctx, om.binaryOp ctx 13 (callkw4) (.str (String.join (([Val.str " at ", fmt14, Val.str ":", fmt18] : List Val).map fun | Val.str sv => sv | _ => ""))) (rt19) = .ok res20 rt21) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (res20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt7 rt9 rt11 : Rt) (k_1 g1 arg0 arg1 arg2 callkw4 g6 call8 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py__format_callback_source_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_format_callback" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_1) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, .none, arg2]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_get_function_source" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (g6) (rt7) = .ok none (rt7)) →
    (isFunction (g6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg0]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (callkw4) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_format_helpers_py__format_callback_source_wp : w17p_Lib_asyncio_format_helpers_py__format_callback_source_spec := by
  unfold w17p_Lib_asyncio_format_helpers_py__format_callback_source_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_format_helpers_py_extract_stack_code (k_1 : Val) : Code :=
{
  name := "extract_stack"
  qualname := "extract_stack"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Replacement for traceback.extract_stack() that only does the\nnecessary work for asyncio debug mode.\n", k_1]
  names := #["sys", "_getframe", "f_back", "constants", "DEBUG_STACK_DEPTH", "traceback", "StackSummary", "extract", "walk_stack", "reverse"]
  localsplusnames := #["f", "limit", "stack"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_format_helpers_py_extract_stack_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (arg0 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt11 rt14 rt15 rt17 rt21 rt22 rt25 rt28 rt29 rt33 : Rt) (k_1 arg0 g1 a4 call5 a8 arg1 g9 a12 g13 a16 m18 self19 g20 a23 call24 callkw27 m30 self31 call32 : Val) (kw26 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_getframe" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call5) "f_back" (rt6) = .ok a8 rt7) →
    (0 < f.fast.size) →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "constants" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "DEBUG_STACK_DEPTH" (rt10) = .ok a12 rt11) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "traceback" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "StackSummary" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "extract" (rt15) = .ok (m18, self19) rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "traceback" r = .ok g20 { r with rt := rt21 }) →
    (∀ ctx, om.getAttr ctx (g20) "walk_stack" (rt21) = .ok a23 rt22) →
    (methodParts (a23) (rt22) = .ok none (rt22)) →
    (isFunction (a23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (a23) (withSelf (.null) [a8]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (kwNames (k_1) (rt25) = .ok kw26 (rt25)) →
    (methodParts (m18) (rt25) = .ok none (rt25)) →
    (isFunction (m18) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [call24, a12, .bool false]) kw26 (rt25) = .ok callkw27 rt28) →
    (rt28.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw27) "reverse" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (callkw27) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt11 rt13 rt17 rt18 rt21 rt24 rt25 rt29 : Rt) (k_1 arg0 g1 a4 call5 a8 arg1 g9 a12 m14 self15 g16 a19 call20 callkw23 m26 self27 call28 : Val) (kw22 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_getframe" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call5) "f_back" (rt6) = .ok a8 rt7) →
    (0 < f.fast.size) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "traceback" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "StackSummary" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "extract" (rt11) = .ok (m14, self15) rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "traceback" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "walk_stack" (rt17) = .ok a19 rt18) →
    (methodParts (a19) (rt18) = .ok none (rt18)) →
    (isFunction (a19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (a19) (withSelf (.null) [a8]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (kwNames (k_1) (rt21) = .ok kw22 (rt21)) →
    (methodParts (m14) (rt21) = .ok none (rt21)) →
    (isFunction (m14) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [call20, arg1, .bool false]) kw22 (rt21) = .ok callkw23 rt24) →
    (rt24.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw23) "reverse" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (callkw23) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 ≠ .none) →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "constants" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 41 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt13 rt14 rt17 rt20 rt21 rt25 : Rt) (k_1 arg0 arg1 g1 a4 g5 a8 m10 self11 g12 a15 call16 callkw19 m22 self23 call24 : Val) (kw18 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 ≠ .none) →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "constants" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "DEBUG_STACK_DEPTH" (rt2) = .ok a4 rt3) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "traceback" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "StackSummary" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "extract" (rt7) = .ok (m10, self11) rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "traceback" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (g12) "walk_stack" (rt13) = .ok a15 rt14) →
    (methodParts (a15) (rt14) = .ok none (rt14)) →
    (isFunction (a15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (a15) (withSelf (.null) [arg0]) [] (rt14) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (kwNames (k_1) (rt17) = .ok kw18 (rt17)) →
    (methodParts (m10) (rt17) = .ok none (rt17)) →
    (isFunction (m10) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [call16, a4, .bool false]) kw18 (rt17) = .ok callkw19 rt20) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw19) "reverse" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) []) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (callkw19) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 ≠ .none) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "traceback" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 57 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt13 rt16 rt17 rt21 : Rt) (k_1 arg0 arg1 g1 a4 m6 self7 g8 a11 call12 callkw15 m18 self19 call20 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_format_helpers_py_extract_stack_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg0 ≠ .none) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "traceback" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "StackSummary" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "extract" (rt3) = .ok (m6, self7) rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "traceback" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "walk_stack" (rt9) = .ok a11 rt10) →
    (methodParts (a11) (rt10) = .ok none (rt10)) →
    (isFunction (a11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [arg0]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (kwNames (k_1) (rt13) = .ok kw14 (rt13)) →
    (methodParts (m6) (rt13) = .ok none (rt13)) →
    (isFunction (m6) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [call12, arg1, .bool false]) kw14 (rt13) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw15) "reverse" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (callkw15) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_format_helpers_py_extract_stack_wp : w17p_Lib_asyncio_format_helpers_py_extract_stack_spec := by
  unfold w17p_Lib_asyncio_format_helpers_py_extract_stack_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_futures_py__convert_future_exc_code : Code :=
{
  name := "_convert_future_exc"
  qualname := "_convert_future_exc"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["type", "concurrent", "futures", "CancelledError", "exceptions", "args", "with_traceback", "__traceback__", "InvalidStateError"]
  localsplusnames := #["exc", "exc_class"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_futures_py__convert_future_exc_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py__convert_future_exc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt12 rt13 rt15 rt18 rt19 rt22 rt25 : Rt) (g1 arg0 call3 g5 a8 a10 g11 a14 a16 callex17 m20 self21 a23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py__convert_future_exc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "concurrent" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "futures" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "CancelledError" (rt7) = .ok a10 rt9) →
    (((((if pyIs (rt9) (call3) (a10) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "exceptions" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "CancelledError" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "args" (rt13) = .ok a16 rt15) →
    ((isExactTuple (a16) : RM Bool) (rt15) = .ok true (rt15)) →
    ((isFunction (a14) : RM Bool) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.callDict ctx (a14) (a16) (.null) (rt15) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex17) "with_traceback" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "__traceback__" (rt19) = .ok a23 rt22) →
    (methodParts (m20) (rt22) = .ok none (rt22)) →
    (isFunction (m20) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [a23]) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (call24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt12 rt13 rt15 rt18 rt19 rt21 rt24 rt25 rt28 rt31 : Rt) (g1 arg0 call3 g5 a8 a10 g11 a14 a16 g17 a20 a22 callex23 m26 self27 a29 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py__convert_future_exc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "concurrent" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "futures" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "CancelledError" (rt7) = .ok a10 rt9) →
    (((((if pyIs (rt9) (call3) (a10) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "concurrent" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "futures" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "InvalidStateError" (rt13) = .ok a16 rt15) →
    (((((if pyIs (rt15) (call3) (a16) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "exceptions" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "InvalidStateError" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "args" (rt19) = .ok a22 rt21) →
    ((isExactTuple (a22) : RM Bool) (rt21) = .ok true (rt21)) →
    ((isFunction (a20) : RM Bool) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.callDict ctx (a20) (a22) (.null) (rt21) = .ok callex23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex23) "with_traceback" (rt24) = .ok (m26, self27) rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "__traceback__" (rt25) = .ok a29 rt28) →
    (methodParts (m26) (rt28) = .ok none (rt28)) →
    (isFunction (m26) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [a29]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt12 rt13 rt15 : Rt) (g1 arg0 call3 g5 a8 a10 g11 a14 a16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py__convert_future_exc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "concurrent" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "futures" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (a8) "CancelledError" (rt7) = .ok a10 rt9) →
    (((((if pyIs (rt9) (call3) (a10) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "concurrent" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "futures" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "InvalidStateError" (rt13) = .ok a16 rt15) →
    (((((if pyIs (rt15) (call3) (a16) then 1 else 0) ^^^ 0) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (arg0) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_futures_py__convert_future_exc_wp : w17p_Lib_asyncio_futures_py__convert_future_exc_spec := by
  unfold w17p_Lib_asyncio_futures_py__convert_future_exc_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_futures_py_wrap_future_code : Code :=
{
  name := "wrap_future"
  qualname := "wrap_future"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Wrap concurrent.futures.Future object.", .str "concurrent.futures.Future is expected, got "]
  names := #["isfuture", "isinstance", "concurrent", "futures", "Future", "events", "get_event_loop", "create_future", "_chain_future"]
  localsplusnames := #["future", "loop", "new_future"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_futures_py_wrap_future_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py_wrap_future_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isfuture" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py_wrap_future_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isfuture" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (arg0) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt18 rt20 rt22 rt24 : Rt) (g1 arg0 call3 g7 g9 a12 a14 call15 call21 ev23 : Val) (cv19 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py_wrap_future_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isfuture" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "concurrent" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "futures" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "Future" (rt11) = .ok a14 rt13) →
    (methodParts (g7) (rt13) = .ok none (rt13)) →
    (isFunction (g7) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    (∀ ctx, om.repr ctx (arg0) (rt18) = .ok (.str cv19) rt20) →
    (methodParts (.cls "AssertionError") (rt20) = .ok none (rt20)) →
    (isFunction (.cls "AssertionError") (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (.cls "AssertionError") (withSelf (.str (String.join (([Val.str "concurrent.futures.Future is expected, got ", Val.str cv19] : List Val).map fun | Val.str sv => sv | _ => ""))) []) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call21) (Val.null) (rt22) = .error (.exc ev23) rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .error (.exc (ev23)) (excFinalRt P { f with instrPtr := 73 } (ev23) (rt24))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt18 rt20 rt21 rt24 rt25 rt29 rt31 rt33 : Rt) (g1 arg0 call3 g7 g9 a12 a14 call15 arg1 g19 a22 call23 m26 self27 call28 g30 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py_wrap_future_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isfuture" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "concurrent" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "futures" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "Future" (rt11) = .ok a14 rt13) →
    (methodParts (g7) (rt13) = .ok none (rt13)) →
    (isFunction (g7) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "events" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (g19) "get_event_loop" (rt20) = .ok a22 rt21) →
    (methodParts (a22) (rt21) = .ok none (rt21)) →
    (isFunction (a22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a22) (withSelf (.null) []) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call23) "create_future" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "_chain_future" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (g30) (rt31) = .ok none (rt31)) →
    (isFunction (g30) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [arg0, call28]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call28) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt18 rt19 rt23 rt25 rt27 : Rt) (g1 arg0 call3 g7 g9 a12 a14 call15 arg1 m20 self21 call22 g24 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_futures_py_wrap_future_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isfuture" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "concurrent" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "futures" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "Future" (rt11) = .ok a14 rt13) →
    (methodParts (g7) (rt13) = .ok none (rt13)) →
    (isFunction (g7) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "create_future" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_chain_future" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg0, call22]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call22) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_futures_py_wrap_future_wp : w17p_Lib_asyncio_futures_py_wrap_future_spec := by
  unfold w17p_Lib_asyncio_futures_py_wrap_future_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_graph_py_capture_call_graph_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "capture_call_graph"
  qualname := "capture_call_graph"
  flags := 67108867
  argcount := 1
  posonlyargcount := 1
  kwonlyargcount := 2
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Capture the async call graph for the current task or the provided Future.\n\nThe graph is represented with three data structures:\n\n* FutureCallGraph(future, call_stack, awaited_by)\n\n  Where 'future' is an instance of asyncio.Future or asyncio.Task.\n\n  'call_stack' is a tuple of FrameGraphEntry objects.\n\n  'awaited_by' is a tuple of FutureCallGraph objects.\n\n* FrameCallGraphEntry(frame)\n\n  Where 'frame' is a frame object of a regular Python function\n  in the call stack.\n\nReceives an optional 'future' argument. If not passed,\nthe current task will be used. If there's no current task, the function\nreturns None.\n\nIf \"capture_call_graph()\" is introspecting *the current task*, the\noptional keyword-only 'depth' argument can be used to skip the specified\nnumber of frames from top of the stack.\n\nIf the optional keyword-only 'limit' argument is provided, each call\nstack in the resulting graph is truncated to include at most\n``abs(limit)`` entries.  If 'limit' is positive, the entries left are\nthe closest to the invocation point.  If 'limit' is negative, the\ntopmost entries are left.  If 'limit' is omitted or None, all entries\nare present.  If 'limit' is 0, the call stack is not captured at all,\nonly \"awaited by\" information is present.\n", k_1, k_2, .str "capture_call_graph() is called outside of a running event loop and no *future* to introspect was provided", .str " object does not appear to be compatible with asyncio.Future"]
  names := #["events", "_get_running_loop", "tasks", "current_task", "_build_graph_for_future", "RuntimeError", "isinstance", "futures", "Future", "TypeError", "sys", "_getframe", "f_generator", "types", "CoroutineType", "AsyncGeneratorType", "append", "FrameCallGraphEntry", "f_back", "_asyncio_awaited_by", "FutureCallGraph", "tuple"]
  localsplusnames := #["future", "depth", "limit", "loop", "call_stack", "f", "is_async", "awaited_by", "parent"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .JUMP_FORWARD, arg := 38 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NONE, arg := 140 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_BACKWARD, arg := 143 }, { op := .CACHE, arg := 0 }, { op := .DELETE_FAST, arg := 5 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 130 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 66 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .DELETE_FAST, arg := 5 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[195, 4, 66, 15, 71, 27, 0, 199, 27, 3, 71, 30, 3]
}

def w17p_Lib_asyncio_graph_py_capture_call_graph_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 : Rt) (k_1 k_2 g1 a4 call5 arg0 g7 call9 ev11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (arg0 = .none) →
    (call5 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "RuntimeError" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [.str "capture_call_graph() is called outside of a running event loop and no *future* to introspect was provided"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 85 } (ev11) (rt12))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 : Rt) (k_1 k_2 g1 a4 call5 arg0 g7 arg2 callkw10 : Val) (kw9 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (arg0 ≠ .none) →
    (call5 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "_build_graph_for_future" r = .ok g7 { r with rt := rt8 }) →
    (kwNames (k_2) (rt8) = .ok kw9 (rt8)) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, arg2]) kw9 (rt8) = .ok callkw10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (callkw10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt13 : Rt) (k_1 k_2 g1 a4 call5 arg0 g7 a10 callkw12 : Val) (kw11 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (arg0 = .none) →
    (call5 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "tasks" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "current_task" (rt8) = .ok a10 rt9) →
    (kwNames (k_1) (rt9) = .ok kw11 (rt9)) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) kw11 (rt9) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (0 < f.fast.size) →
    (callkw12 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt13 rt15 rt18 : Rt) (k_1 k_2 g1 a4 call5 arg0 g7 a10 callkw12 g14 arg2 callkw17 : Val) (kw11 kw16 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (arg0 ≠ .none) →
    (call5 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "tasks" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "current_task" (rt8) = .ok a10 rt9) →
    (kwNames (k_1) (rt9) = .ok kw11 (rt9)) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) kw11 (rt9) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (((((if pyIs (rt13) (arg0) (callkw12) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "_build_graph_for_future" r = .ok g14 { r with rt := rt15 }) →
    (kwNames (k_2) (rt15) = .ok kw16 (rt15)) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg0, arg2]) kw16 (rt15) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (callkw17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt27 rt29 rt31 : Rt) (k_1 k_2 g1 a4 call5 arg0 g7 a10 callkw12 g14 g16 a19 call20 g24 call28 ev30 : Val) (cv26 : String) (kw11 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (arg0 = .none) →
    (call5 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "tasks" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "current_task" (rt8) = .ok a10 rt9) →
    (kwNames (k_1) (rt9) = .ok kw11 (rt9)) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) kw11 (rt9) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (0 < f.fast.size) →
    (callkw12 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "isinstance" r = .ok g14 { r with rt := rt15 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "futures" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "Future" (rt17) = .ok a19 rt18) →
    (methodParts (g14) (rt18) = .ok none (rt18)) →
    (isFunction (g14) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [callkw12, a19]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call20) (rt21) = .ok false rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "TypeError" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.repr ctx (callkw12) (rt25) = .ok (.str cv26) rt27) →
    (methodParts (g24) (rt27) = .ok none (rt27)) →
    (isFunction (g24) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [.str (String.join (([Val.str cv26, Val.str " object does not appear to be compatible with asyncio.Future"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call28) (Val.null) (rt29) = .error (.exc ev30) rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .error (.exc (ev30)) (excFinalRt P { f with instrPtr := 161 } (ev30) (rt31))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt27 rt29 rt31 : Rt) (k_1 k_2 g1 a4 call5 arg0 g7 a10 callkw12 g14 g16 a19 call20 g24 call28 ev30 : Val) (cv26 : String) (kw11 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_graph_py_capture_call_graph_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (3 < f.fast.size) →
    (arg0 ≠ .none) →
    (call5 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "tasks" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "current_task" (rt8) = .ok a10 rt9) →
    (kwNames (k_1) (rt9) = .ok kw11 (rt9)) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call5]) kw11 (rt9) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (((((if pyIs (rt13) (arg0) (callkw12) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "isinstance" r = .ok g14 { r with rt := rt15 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "futures" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "Future" (rt17) = .ok a19 rt18) →
    (methodParts (g14) (rt18) = .ok none (rt18)) →
    (isFunction (g14) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg0, a19]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call20) (rt21) = .ok false rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "TypeError" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.repr ctx (arg0) (rt25) = .ok (.str cv26) rt27) →
    (methodParts (g24) (rt27) = .ok none (rt27)) →
    (isFunction (g24) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [.str (String.join (([Val.str cv26, Val.str " object does not appear to be compatible with asyncio.Future"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call28) (Val.null) (rt29) = .error (.exc ev30) rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .error (.exc (ev30)) (excFinalRt P { f with instrPtr := 161 } (ev30) (rt31)))

theorem w17p_Lib_asyncio_graph_py_capture_call_graph_wp : w17p_Lib_asyncio_graph_py_capture_call_graph_spec := by
  unfold w17p_Lib_asyncio_graph_py_capture_call_graph_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_locks_py_Lock___init___code : Code :=
{
  name := "__init__"
  qualname := "Lock.__init__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_waiters", "_locked"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_locks_py_Lock___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Lock___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Lock___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_locked" (.bool false) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_locks_py_Lock___init___wp : w17p_Lib_asyncio_locks_py_Lock___init___spec := by
  unfold w17p_Lib_asyncio_locks_py_Lock___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_locks_py_Condition___init___code : Code :=
{
  name := "__init__"
  qualname := "Condition.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["Lock", "_lock", "locked", "acquire", "release", "collections", "deque", "_waiters"]
  localsplusnames := #["self", "lock"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_locks_py_Condition___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Lock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt12 rt14 rt16 rt17 rt20 rt21 : Rt) (arg1 g1 call3 arg0 a7 a10 a13 g15 a18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Lock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (call3) (rt4) = .ok () rt5) →
    (∀ ctx, om.getAttr ctx (call3) "locked" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a7) (rt6) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (call3) "acquire" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a10) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (call3) "release" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a13) (rt12) = .ok () rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "collections" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "deque" (rt16) = .ok a18 rt17) →
    (methodParts (a18) (rt17) = .ok none (rt17)) →
    (isFunction (a18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) []) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call19) (rt20) = .ok () rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 17 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt13 rt16 rt17 : Rt) (arg1 arg0 a3 a6 a9 g11 a14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Condition___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_lock" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "locked" (rt1) = .ok a3 rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "locked" (a3) (rt2) = .ok () rt4) →
    (∀ ctx, om.getAttr ctx (arg1) "acquire" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "acquire" (a6) (rt5) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg1) "release" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "release" (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "collections" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "deque" (rt12) = .ok a14 rt13) →
    (methodParts (a14) (rt13) = .ok none (rt13)) →
    (isFunction (a14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a14) (withSelf (.null) []) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (call15) (rt16) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_locks_py_Condition___init___wp : w17p_Lib_asyncio_locks_py_Condition___init___spec := by
  unfold w17p_Lib_asyncio_locks_py_Condition___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_locks_py_Condition__notify_code : Code :=
{
  name := "_notify"
  qualname := "Condition._notify"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["_waiters", "done", "set_result"]
  localsplusnames := #["self", "n", "idx", "fut"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 63 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_locks_py_Condition__notify_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Condition__notify_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_waiters" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg0 a2 it3 idx4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_locks_py_Condition__notify_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_waiters" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_locks_py_Condition__notify_wp : w17p_Lib_asyncio_locks_py_Condition__notify_spec := by
  unfold w17p_Lib_asyncio_locks_py_Condition__notify_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code : Code :=
{
  name := "_get_loop"
  qualname := "_LoopBoundMixin._get_loop"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none, .str " is bound to a different event loop"]
  names := #["events", "_get_running_loop", "_loop", "_global_lock", "RuntimeError"]
  localsplusnames := #["self", "loop"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 48 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[179, 21, 65, 48, 5, 193, 48, 11, 66, 0, 9]
}

def w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt12 rt14 rt16 rt18 : Rt) (g1 a4 call5 arg0 a8 a10 g11 call15 ev17 : Val) (cv13 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (a8 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt7) = .ok a10 rt9) →
    (((((if pyIs (rt9) (call5) (a10) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "RuntimeError" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.repr ctx (arg0) (rt12) = .ok (.str cv13) rt14) →
    (methodParts (g11) (rt14) = .ok none (rt14)) →
    (isFunction (g11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [.str (String.join (([Val.str cv13, Val.str " is bound to a different event loop"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call15) (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 109 } (ev17) (rt18))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 : Rt) (g1 a4 call5 arg0 a8 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (a8 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt7) = .ok a10 rt9) →
    (((((if pyIs (rt9) (call5) (a10) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call5) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt13 rt16 rt18 rt19 rt21 rt23 rt24 rt27 rt29 rt31 rt33 : Rt) (g1 a4 call5 arg0 a8 g9 sm11 sself12 sm14 sself15 call17 a20 call22 a25 g26 call30 ev32 : Val) (cv28 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (a8 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_global_lock" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 1) (rt10) = .ok (some (sm11, sself12)) rt13) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 0) (rt13) = .ok (some (sm14, sself15)) rt16) →
    (methodParts (sm14) (rt16) = .ok none (rt16)) →
    (isFunction (sm14) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm14) (withSelf (sself15) []) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt18) = .ok a20 rt19) →
    (a20 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call5) (rt19) = .ok () rt21) →
    (methodParts (sm11) (rt21) = .ok none (rt21)) →
    (isFunction (sm11) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm11) (withSelf (sself12) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt23) = .ok a25 rt24) →
    (((((if pyIs (rt24) (call5) (a25) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "RuntimeError" r = .ok g26 { r with rt := rt27 }) →
    (∀ ctx, om.repr ctx (arg0) (rt27) = .ok (.str cv28) rt29) →
    (methodParts (g26) (rt29) = .ok none (rt29)) →
    (isFunction (g26) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [.str (String.join (([Val.str cv28, Val.str " is bound to a different event loop"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call30) (Val.null) (rt31) = .error (.exc ev32) rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .error (.exc (ev32)) (excFinalRt P { f with instrPtr := 109 } (ev32) (rt33))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt13 rt16 rt18 rt19 rt21 rt23 rt24 : Rt) (g1 a4 call5 arg0 a8 g9 sm11 sself12 sm14 sself15 call17 a20 call22 a25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (a8 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_global_lock" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 1) (rt10) = .ok (some (sm11, sself12)) rt13) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 0) (rt13) = .ok (some (sm14, sself15)) rt16) →
    (methodParts (sm14) (rt16) = .ok none (rt16)) →
    (isFunction (sm14) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm14) (withSelf (sself15) []) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt18) = .ok a20 rt19) →
    (a20 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call5) (rt19) = .ok () rt21) →
    (methodParts (sm11) (rt21) = .ok none (rt21)) →
    (isFunction (sm11) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (sm11) (withSelf (sself12) [.none, .none, .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt23) = .ok a25 rt24) →
    (((((if pyIs (rt24) (call5) (a25) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (call5) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt13 rt16 rt18 rt19 rt22 rt23 rt26 rt28 rt30 rt32 : Rt) (g1 a4 call5 arg0 a8 g9 sm11 sself12 sm14 sself15 call17 a20 call21 a24 g25 call29 ev31 : Val) (cv27 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (a8 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_global_lock" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 1) (rt10) = .ok (some (sm11, sself12)) rt13) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 0) (rt13) = .ok (some (sm14, sself15)) rt16) →
    (methodParts (sm14) (rt16) = .ok none (rt16)) →
    (isFunction (sm14) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm14) (withSelf (sself15) []) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt18) = .ok a20 rt19) →
    (a20 ≠ .none) →
    (methodParts (sm11) (rt19) = .ok none (rt19)) →
    (isFunction (sm11) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (sm11) (withSelf (sself12) [.none, .none, .none]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt22) = .ok a24 rt23) →
    (((((if pyIs (rt23) (call5) (a24) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "RuntimeError" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.repr ctx (arg0) (rt26) = .ok (.str cv27) rt28) →
    (methodParts (g25) (rt28) = .ok none (rt28)) →
    (isFunction (g25) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [.str (String.join (([Val.str cv27, Val.str " is bound to a different event loop"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call29) (Val.null) (rt30) = .error (.exc ev31) rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .error (.exc (ev31)) (excFinalRt P { f with instrPtr := 109 } (ev31) (rt32))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt13 rt16 rt18 rt19 rt22 rt23 : Rt) (g1 a4 call5 arg0 a8 g9 sm11 sself12 sm14 sself15 call17 a20 call21 a24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt6) = .ok a8 rt7) →
    (a8 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_global_lock" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 1) (rt10) = .ok (some (sm11, sself12)) rt13) →
    (∀ ctx, om.lookupSpecial ctx (g9) (specialName 0) (rt13) = .ok (some (sm14, sself15)) rt16) →
    (methodParts (sm14) (rt16) = .ok none (rt16)) →
    (isFunction (sm14) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (sm14) (withSelf (sself15) []) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt18) = .ok a20 rt19) →
    (a20 ≠ .none) →
    (methodParts (sm11) (rt19) = .ok none (rt19)) →
    (isFunction (sm11) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (sm11) (withSelf (sself12) [.none, .none, .none]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt22) = .ok a24 rt23) →
    (((((if pyIs (rt23) (call5) (a24) then 1 else 0) ^^^ 1) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call5) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_wp : w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_spec := by
  unfold w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__set_socket_extra_code (k_3 : Val) : Code :=
{
  name := "_set_socket_extra"
  qualname := "_set_socket_extra"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "socket", .str "sockname", .str "getsockname() failed on %r", k_3, .str "peername"]
  names := #["trsock", "TransportSocket", "_extra", "getsockname", "socket", "error", "_loop", "get_debug", "logger", "warning", "getpeername"]
  localsplusnames := #["transport", "sock"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 131 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[166, 29, 65, 54, 0, 193, 21, 29, 67, 10, 0, 193, 54, 65, 14, 67, 7, 3, 195, 6, 1, 67, 7, 3, 195, 10, 36, 67, 50, 3, 195, 49, 1, 67, 50, 3]
}

def w17p_Lib_asyncio_proactor_events_py__set_socket_extra_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__set_socket_extra_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trsock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt10 rt14 rt15 rt17 rt18 rt21 : Rt) (k_3 g1 a4 arg1 call5 arg0 a8 m11 self12 call13 a16 a19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__set_socket_extra_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trsock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "TransportSocket" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg1]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setItem ctx (a8) (.str "socket") (call5) (rt7) = .ok () rt9) →
    (∀ ctx, om.getMethod ctx (arg1) "getsockname" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.setItem ctx (a16) (.str "sockname") (call13) (rt15) = .ok () rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.contains ctx (a19) (.str "peername") (rt18) = .ok true rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt10 rt14 rt15 rt17 rt18 rt21 rt22 rt26 rt27 rt29 : Rt) (k_3 g1 a4 arg1 call5 arg0 a8 m11 self12 call13 a16 a19 m23 self24 call25 a28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__set_socket_extra_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trsock" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "TransportSocket" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg1]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setItem ctx (a8) (.str "socket") (call5) (rt7) = .ok () rt9) →
    (∀ ctx, om.getMethod ctx (arg1) "getsockname" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.setItem ctx (a16) (.str "sockname") (call13) (rt15) = .ok () rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.contains ctx (a19) (.str "peername") (rt18) = .ok false rt21) →
    (∀ ctx, om.getMethod ctx (arg1) "getpeername" (rt21) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setItem ctx (a28) (.str "peername") (call25) (rt27) = .ok () rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__set_socket_extra_wp : w17p_Lib_asyncio_proactor_events_py__set_socket_extra_spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__set_socket_extra_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___code : Code :=
{
  name := "__init__"
  qualname := "_ProactorBasePipeTransport.__init__"
  flags := 134217731
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.none]
  names := #["super", "__init__", "_set_extra", "_sock", "set_protocol", "_server", "_buffer", "_read_fut", "_write_fut", "_pending_write", "_conn_lost", "_closing", "_called_connection_lost", "_eof_written", "_empty_waiter", "_attach", "_loop", "call_soon", "_protocol", "connection_made", "futures", "_set_result_unless_cancelled"]
  localsplusnames := #["self", "loop", "sock", "protocol", "waiter", "extra", "server", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 81 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 96 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 rt19 rt23 rt24 rt25 rt26 rt27 rt28 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt38 rt41 rt43 rt46 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg5 arg1 call11 m14 self15 arg2 call16 m20 self21 arg3 call22 arg6 a35 a37 m39 self40 a42 a44 call45 arg4 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg5, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_extra" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg2]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt17) = .ok () rt18) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg3]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg6) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "_called_connection_lost" (.bool false) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof_written" (.bool false) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt33) = .ok a35 rt34) →
    (a35 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "call_soon" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt38) = .ok a42 rt41) →
    (∀ ctx, om.getAttr ctx (a42) "connection_made" (rt41) = .ok a44 rt43) →
    (methodParts (m39) (rt43) = .ok none (rt43)) →
    (isFunction (m39) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [a44, arg0]) [] (rt43) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (arg4 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 rt19 rt23 rt24 rt25 rt26 rt27 rt28 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt38 rt41 rt43 rt46 rt47 rt49 rt53 rt54 rt57 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg5 arg1 call11 m14 self15 arg2 call16 m20 self21 arg3 call22 arg6 a35 a37 m39 self40 a42 a44 call45 arg4 a48 m50 self51 g52 a55 call56 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg5, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_extra" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg2]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt17) = .ok () rt18) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg3]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg6) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "_called_connection_lost" (.bool false) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof_written" (.bool false) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt33) = .ok a35 rt34) →
    (a35 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "call_soon" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt38) = .ok a42 rt41) →
    (∀ ctx, om.getAttr ctx (a42) "connection_made" (rt41) = .ok a44 rt43) →
    (methodParts (m39) (rt43) = .ok none (rt43)) →
    (isFunction (m39) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [a44, arg0]) [] (rt43) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (arg4 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt46) = .ok a48 rt47) →
    (∀ ctx, om.getMethod ctx (a48) "call_soon" (rt47) = .ok (m50, self51) rt49) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt49 → loadGlobal e "futures" r = .ok g52 { r with rt := rt53 }) →
    (∀ ctx, om.getAttr ctx (g52) "_set_result_unless_cancelled" (rt53) = .ok a55 rt54) →
    (methodParts (m50) (rt54) = .ok none (rt54)) →
    (isFunction (m50) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) [a55, arg4, .none]) [] (rt54) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 77) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 rt19 rt23 rt24 rt25 rt26 rt27 rt28 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt38 rt42 rt43 rt45 rt48 rt50 rt53 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg5 arg1 call11 m14 self15 arg2 call16 m20 self21 arg3 call22 arg6 a35 a37 m39 self40 call41 a44 m46 self47 a49 a51 call52 arg4 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg5, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_extra" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg2]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt17) = .ok () rt18) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg3]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg6) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "_called_connection_lost" (.bool false) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof_written" (.bool false) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt33) = .ok a35 rt34) →
    (a35 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "_attach" (rt36) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg0]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "call_soon" (rt43) = .ok (m46, self47) rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt45) = .ok a49 rt48) →
    (∀ ctx, om.getAttr ctx (a49) "connection_made" (rt48) = .ok a51 rt50) →
    (methodParts (m46) (rt50) = .ok none (rt50)) →
    (isFunction (m46) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) [a51, arg0]) [] (rt50) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (arg4 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 74) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt17 rt18 rt19 rt23 rt24 rt25 rt26 rt27 rt28 rt29 rt30 rt31 rt32 rt33 rt34 rt36 rt38 rt42 rt43 rt45 rt48 rt50 rt53 rt54 rt56 rt60 rt61 rt64 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg5 arg1 call11 m14 self15 arg2 call16 m20 self21 arg3 call22 arg6 a35 a37 m39 self40 call41 a44 m46 self47 a49 a51 call52 arg4 a55 m57 self58 g59 a62 call63 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (7 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (∀ ctx, om.call ctx (g3) (if (5 &&& 2 != 0) || (g3 == .cls "super") then [dv5, arg0] else []) [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg5, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_extra" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg2]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt17) = .ok () rt18) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg3]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg6) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "_called_connection_lost" (.bool false) (rt30) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof_written" (.bool false) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt33) = .ok a35 rt34) →
    (a35 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "_attach" (rt36) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg0]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "call_soon" (rt43) = .ok (m46, self47) rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt45) = .ok a49 rt48) →
    (∀ ctx, om.getAttr ctx (a49) "connection_made" (rt48) = .ok a51 rt50) →
    (methodParts (m46) (rt50) = .ok none (rt50)) →
    (isFunction (m46) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) [a51, arg0]) [] (rt50) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (arg4 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt53) = .ok a55 rt54) →
    (∀ ctx, om.getMethod ctx (a55) "call_soon" (rt54) = .ok (m57, self58) rt56) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt56 → loadGlobal e "futures" r = .ok g59 { r with rt := rt60 }) →
    (∀ ctx, om.getAttr ctx (g59) "_set_result_unless_cancelled" (rt60) = .ok a62 rt61) →
    (methodParts (m57) (rt61) = .ok none (rt61)) →
    (isFunction (m57) (rt61) = .ok false (rt61)) →
    (∀ ctx, om.call ctx (m57) (withSelf (self58) [a62, arg4, .none]) [] (rt61) = .ok call63 rt64) →
    (rt64.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 84) f none rt = .ok (.none) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___wp : w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___code (k_2 : Val) : Code :=
{
  name := "__del__"
  qualname := "_ProactorBasePipeTransport.__del__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .str "unclosed transport ", k_2]
  names := #["_sock", "ResourceWarning", "close"]
  localsplusnames := #["self", "_warn"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_2 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt9 rt10 rt12 rt16 : Rt) (k_2 arg0 a2 arg1 g5 callkw8 a11 m13 self14 call15 : Val) (cv3 : String) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.repr ctx (arg0) (rt1) = .ok (.str cv3) rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "ResourceWarning" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_2) (rt6) = .ok kw7 (rt6)) →
    (methodParts (arg1) (rt6) = .ok none (rt6)) →
    (isFunction (arg1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [.str (String.join (([Val.str "unclosed transport ", Val.str cv3] : List Val).map fun | Val.str sv => sv | _ => "")), g5, arg0]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "close" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___wp : w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_code (k_1 : Val) : Code :=
{
  name := "_fatal_error"
  qualname := "_ProactorBasePipeTransport._fatal_error"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "%r: %s", k_1, .str "message", .str "exception", .str "transport", .str "protocol"]
  names := #["isinstance", "OSError", "_loop", "get_debug", "logger", "debug", "call_exception_handler", "_protocol", "_force_close"]
  localsplusnames := #["self", "exc", "message"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 45 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 65, 61, 66, 19, 0, 194, 19, 19, 66, 38, 3]
}

def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (k_1 ev1 arg0 m4 self5 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "_force_close" (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2))) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt14 rt17 rt18 rt20 rt21 rt25 : Rt) (k_1 g1 arg1 g3 call5 arg0 a10 m12 self13 arg2 a15 mp16 call19 m22 self23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "OSError" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "call_exception_handler" (rt9) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt11) = .ok a15 rt14) →
    (mkDict (rt14) = .ok mp16 rt17) →
    (∀ e, (dictFromItems e ([(.str "message"), (arg2), (.str "exception"), (arg1), (.str "transport"), (arg0), (.str "protocol"), (a15)]) (mp16) : RM Unit) (rt17) = .ok () rt18) →
    (methodParts (m12) (rt18) = .ok none (rt18)) →
    (isFunction (m12) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [mp16]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_force_close" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [arg1]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt20 rt24 rt25 rt29 : Rt) (k_1 g1 arg1 g3 call5 arg0 a10 m12 self13 call14 g18 a21 arg2 callkw23 m26 self27 call28 : Val) (kw22 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "OSError" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get_debug" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok true rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "logger" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (g18) "debug" (rt19) = .ok a21 rt20) →
    (kwNames (k_1) (rt20) = .ok kw22 (rt20)) →
    (methodParts (a21) (rt20) = .ok none (rt20)) →
    (isFunction (a21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (a21) (withSelf (.null) [.str "%r: %s", arg0, arg2, .bool true]) kw22 (rt20) = .ok callkw23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_force_close" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [arg1]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt18 rt22 : Rt) (k_1 g1 arg1 g3 call5 arg0 a10 m12 self13 call14 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "OSError" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get_debug" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok false rt17) →
    (∀ ctx, om.getMethod ctx (arg0) "_force_close" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [arg1]) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_wp : w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code : Code :=
{
  name := "_force_close"
  qualname := "_ProactorBasePipeTransport._force_close"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["_empty_waiter", "done", "set_result", "set_exception", "_closing", "_called_connection_lost", "_conn_lost", "_write_fut", "cancel", "_read_fut", "_pending_write", "_buffer", "_loop", "call_soon", "_call_connection_lost"]
  localsplusnames := #["self", "exc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 92 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 27 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 : Rt) (arg0 a2 a4 a8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.isTrue ctx (a8) (rt7) = .ok true rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt8 rt11 rt12 rt13 rt16 rt17 rt19 rt23 rt24 rt25 rt28 rt29 rt31 rt35 rt36 rt37 rt38 rt39 rt41 rt44 rt47 : Rt) (arg0 a2 a4 a9 res10 a14 a18 m20 self21 call22 a26 a30 m32 self33 call34 a40 m42 self43 a45 arg1 call46 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt6) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (a9) (Val.int 1) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res10) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "cancel" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt23) = .ok () rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.isTrue ctx (a26) (rt25) = .ok true rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "cancel" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) []) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt35) = .ok () rt36) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt37) = .ok () rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.getMethod ctx (a40) "call_soon" (rt39) = .ok (m42, self43) rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt41) = .ok a45 rt44) →
    (methodParts (m42) (rt44) = .ok none (rt44)) →
    (isFunction (m42) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) [a45, arg1]) [] (rt44) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 61) f none rt = .ok (.none) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt8 rt11 rt12 rt13 rt16 rt17 rt19 rt23 rt24 rt25 rt28 rt29 rt30 rt31 rt33 rt36 rt39 : Rt) (arg0 a2 a4 a9 res10 a14 a18 m20 self21 call22 a26 a32 m34 self35 a37 arg1 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt6) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (a9) (Val.int 1) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res10) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "cancel" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt23) = .ok () rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.isTrue ctx (a26) (rt25) = .ok false rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt29) = .ok () rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getMethod ctx (a32) "call_soon" (rt31) = .ok (m34, self35) rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt33) = .ok a37 rt36) →
    (methodParts (m34) (rt36) = .ok none (rt36)) →
    (isFunction (m34) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [a37, arg1]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt8 rt11 rt12 rt13 rt16 rt17 rt20 rt21 rt23 rt27 rt28 rt29 rt30 rt31 rt33 rt36 rt39 : Rt) (arg0 a2 a4 a9 res10 a14 a18 a22 m24 self25 call26 a32 m34 self35 a37 arg1 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt6) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (a9) (Val.int 1) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res10) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "cancel" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt29) = .ok () rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getMethod ctx (a32) "call_soon" (rt31) = .ok (m34, self35) rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt33) = .ok a37 rt36) →
    (methodParts (m34) (rt36) = .ok none (rt36)) →
    (isFunction (m34) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [a37, arg1]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt8 rt11 rt12 rt13 rt16 rt17 rt20 rt21 rt22 rt23 rt25 rt28 rt31 : Rt) (arg0 a2 a4 a9 res10 a14 a18 a24 m26 self27 a29 arg1 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt6) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 13 (a9) (Val.int 1) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res10) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt21) = .ok () rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "call_soon" (rt23) = .ok (m26, self27) rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt25) = .ok a29 rt28) →
    (methodParts (m26) (rt28) = .ok none (rt28)) →
    (isFunction (m26) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [a29, arg1]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt15 rt16 rt19 : Rt) (arg0 a2 a4 m6 self7 call8 a13 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "done" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok true rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok true rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt12 rt15 rt16 rt17 rt20 rt21 rt24 rt25 rt27 rt31 rt32 rt33 rt34 rt35 rt37 rt40 rt43 : Rt) (arg0 a2 a4 a8 a13 res14 a18 a22 a26 m28 self29 call30 a36 m38 self39 a41 arg1 call42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.isTrue ctx (a8) (rt7) = .ok false rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 13 (a13) (Val.int 1) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res14) (rt15) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "cancel" (rt25) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt33) = .ok () rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "call_soon" (rt35) = .ok (m38, self39) rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt37) = .ok a41 rt40) →
    (methodParts (m38) (rt40) = .ok none (rt40)) →
    (isFunction (m38) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [a41, arg1]) [] (rt40) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt12 rt15 rt16 rt17 rt20 rt21 rt24 rt25 rt26 rt27 rt29 rt32 rt35 : Rt) (arg0 a2 a4 a8 a13 res14 a18 a22 a28 m30 self31 a33 arg1 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.isTrue ctx (a8) (rt7) = .ok false rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 13 (a13) (Val.int 1) (rt12) = .ok res14 rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res14) (rt15) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt25) = .ok () rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "call_soon" (rt27) = .ok (m30, self31) rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt29) = .ok a33 rt32) →
    (methodParts (m30) (rt32) = .ok none (rt32)) →
    (isFunction (m30) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [a33, arg1]) [] (rt32) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt15 rt16 rt17 rt20 rt21 rt22 rt25 rt26 rt28 rt32 rt33 rt34 rt37 rt38 rt40 rt44 rt45 rt46 rt47 rt48 rt50 rt53 rt56 : Rt) (arg0 a2 a4 m6 self7 call8 a13 a18 res19 a23 a27 m29 self30 call31 a35 a39 m41 self42 call43 a49 m51 self52 a54 arg1 call55 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "done" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok false rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt15) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (a18) (Val.int 1) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "cancel" (rt26) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) []) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.isTrue ctx (a35) (rt34) = .ok true rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt37) = .ok a39 rt38) →
    (∀ ctx, om.getMethod ctx (a39) "cancel" (rt38) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt44) = .ok () rt45) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt45) = .ok () rt46) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt46) = .ok () rt47) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.getMethod ctx (a49) "call_soon" (rt48) = .ok (m51, self52) rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt50) = .ok a54 rt53) →
    (methodParts (m51) (rt53) = .ok none (rt53)) →
    (isFunction (m51) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m51) (withSelf (self52) [a54, arg1]) [] (rt53) = .ok call55 rt56) →
    (rt56.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 68) f none rt = .ok (.none) { rt56 with pyRecursionRemaining := (rt56).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt15 rt16 rt17 rt20 rt21 rt22 rt25 rt26 rt28 rt32 rt33 rt34 rt37 rt38 rt39 rt40 rt42 rt45 rt48 : Rt) (arg0 a2 a4 m6 self7 call8 a13 a18 res19 a23 a27 m29 self30 call31 a35 a41 m43 self44 a46 arg1 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "done" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok false rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt15) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 13 (a18) (Val.int 1) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "cancel" (rt26) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) []) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.isTrue ctx (a35) (rt34) = .ok false rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt37) = .ok () rt38) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt38) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.getMethod ctx (a41) "call_soon" (rt40) = .ok (m43, self44) rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt42) = .ok a46 rt45) →
    (methodParts (m43) (rt45) = .ok none (rt45)) →
    (isFunction (m43) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m43) (withSelf (self44) [a46, arg1]) [] (rt45) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt19 rt22 rt23 rt26 : Rt) (arg0 a2 a4 m6 self7 call8 arg1 a13 m15 self16 call17 a20 a24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "done" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "set_result" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.none]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok true rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt19 rt22 rt23 rt26 : Rt) (arg0 a2 a4 m6 self7 call8 arg1 a13 m15 self16 call17 a20 a24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "done" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "set_exception" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok true rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt19 rt22 rt23 rt26 rt27 rt28 rt31 rt32 rt33 rt36 rt37 rt39 rt43 rt44 rt45 rt48 rt49 rt51 rt55 rt56 rt57 rt58 rt59 rt61 rt64 rt67 : Rt) (arg0 a2 a4 m6 self7 call8 arg1 a13 m15 self16 call17 a20 a24 a29 res30 a34 a38 m40 self41 call42 a46 a50 m52 self53 call54 a60 m62 self63 a65 call66 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "done" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "set_result" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.none]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok false rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.binaryOp ctx 13 (a29) (Val.int 1) (rt28) = .ok res30 rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res30) (rt31) = .ok () rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.isTrue ctx (a34) (rt33) = .ok true rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "cancel" (rt37) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) []) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt43) = .ok () rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.isTrue ctx (a46) (rt45) = .ok true rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.getMethod ctx (a50) "cancel" (rt49) = .ok (m52, self53) rt51) →
    (methodParts (m52) (rt51) = .ok none (rt51)) →
    (isFunction (m52) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) []) [] (rt51) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_fut" (.none) (rt55) = .ok () rt56) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt56) = .ok () rt57) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt57) = .ok () rt58) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt58) = .ok a60 rt59) →
    (∀ ctx, om.getMethod ctx (a60) "call_soon" (rt59) = .ok (m62, self63) rt61) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt61) = .ok a65 rt64) →
    (methodParts (m62) (rt64) = .ok none (rt64)) →
    (isFunction (m62) (rt64) = .ok false (rt64)) →
    (∀ ctx, om.call ctx (m62) (withSelf (self63) [a65, arg1]) [] (rt64) = .ok call66 rt67) →
    (rt67.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 84) f none rt = .ok (.none) { rt67 with pyRecursionRemaining := (rt67).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt19 rt22 rt23 rt26 rt27 rt28 rt31 rt32 rt33 rt36 rt37 rt39 rt43 rt44 rt45 rt48 rt49 rt50 rt51 rt53 rt56 rt59 : Rt) (arg0 a2 a4 m6 self7 call8 arg1 a13 m15 self16 call17 a20 a24 a29 res30 a34 a38 m40 self41 call42 a46 a52 m54 self55 a57 call58 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "done" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "set_result" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.none]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_called_connection_lost" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok false rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool true) (rt26) = .ok () rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.binaryOp ctx 13 (a29) (Val.int 1) (rt28) = .ok res30 rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (res30) (rt31) = .ok () rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.isTrue ctx (a34) (rt33) = .ok true rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "cancel" (rt37) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) []) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_fut" (.none) (rt43) = .ok () rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_fut" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.isTrue ctx (a46) (rt45) = .ok false rt48) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_write" (Val.int 0) (rt48) = .ok () rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (.none) (rt49) = .ok () rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.getMethod ctx (a52) "call_soon" (rt51) = .ok (m54, self55) rt53) →
    (∀ ctx, om.getAttr ctx (arg0) "_call_connection_lost" (rt53) = .ok a57 rt56) →
    (methodParts (m54) (rt56) = .ok none (rt56)) →
    (isFunction (m54) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) [a57, arg1]) [] (rt56) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 75) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_wp : w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_spec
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
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___code : Code :=
{
  name := "__init__"
  qualname := "_ProactorReadPipeTransport.__init__"
  flags := 134217731
  argcount := 8
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 1
  stacksize := 8
  consts := #[.int (1)]
  names := #["_pending_data_length", "_paused", "super", "__init__", "bytearray", "_data", "_loop", "call_soon", "_loop_reading"]
  localsplusnames := #["self", "loop", "sock", "protocol", "waiter", "extra", "server", "buffer_size", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_data_length" (.int (-1)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt20 rt22 rt25 rt28 rt29 : Rt) (cf2 arg0 g5 dv7 sup9 sa11 arg1 arg2 arg3 arg4 arg5 arg6 call13 g15 arg7 call17 a21 m23 self24 a26 call27 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_pending_data_length" (.int (-1)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_paused" (.bool true) (rt3) = .ok () rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "super" r = .ok g5 { r with rt := rt6 }) →
    (cellGet (cf2) (rt6) = .ok dv7 rt8) →
    (dv7 ≠ .null) →
    (∀ ctx, om.call ctx (g5) (if (13 &&& 2 != 0) || (g5 == .cls "super") then [dv7, arg0] else []) [] (rt8) = .ok sup9 rt10) →
    (∀ ctx, om.getAttr ctx (sup9) "__init__" (rt10) = .ok sa11 rt12) →
    (methodParts (sa11) (rt12) = .ok none (rt12)) →
    (isFunction (sa11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sa11) (withSelf (.null) [arg1, arg2, arg3, arg4, arg5, arg6]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "bytearray" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg7]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_data" (call17) (rt18) = .ok () rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "call_soon" (rt20) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop_reading" (rt22) = .ok a26 rt25) →
    (methodParts (m23) (rt25) = .ok none (rt25)) →
    (isFunction (m23) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [a26]) [] (rt25) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_paused" (.bool false) (rt28) = .ok () rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___wp : w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code (k_4 : Val) : Code :=
{
  name := "write"
  qualname := "_ProactorBaseWritePipeTransport.write"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "data argument must be a bytes-like object, not ", .str "write_eof() already called", .str "unable to write; sendfile is in progress", .str "socket.send() raised exception.", k_4]
  names := #["isinstance", "bytes", "bytearray", "memoryview", "TypeError", "type", "__name__", "_eof_written", "RuntimeError", "_empty_waiter", "_conn_lost", "constants", "LOG_THRESHOLD_FOR_CONNLOST_WRITES", "logger", "warning", "_write_fut", "_buffer", "_loop_writing", "_maybe_pause_protocol", "extend"]
  localsplusnames := #["self", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 g13 g15 call17 a20 fmt21 call23 ev25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "TypeError" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg1]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call17) "__name__" (rt18) = .ok a20 rt19) →
    (∀ sv, (a20) ≠ .str sv) →
    (∀ ctx, om.format ctx (a20) .null (rt19) = .ok fmt21 rt22) →
    (methodParts (g13) (rt22) = .ok none (rt22)) →
    (isFunction (g13) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str (String.join (([Val.str "data argument must be a bytes-like object, not ", fmt21] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call23) (Val.null) (rt24) = .error (.exc ev25) rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .error (.exc (ev25)) (excFinalRt P { f with instrPtr := 67 } (ev25) (rt26))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt22 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 g17 call19 ev21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_eof_written" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "RuntimeError" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [.str "write_eof() already called"]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call19) (Val.null) (rt20) = .error (.exc ev21) rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .error (.exc (ev21)) (excFinalRt P { f with instrPtr := 96 } (ev21) (rt22))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt22 rt24 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 g19 call21 ev23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_eof_written" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt16) = .ok a18 rt17) →
    (a18 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "RuntimeError" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [.str "unable to write; sendfile is in progress"]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call21) (Val.null) (rt22) = .error (.exc ev23) rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev23)) (excFinalRt P { f with instrPtr := 121 } (ev23) (rt24))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_eof_written" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt27 rt29 rt33 rt35 rt38 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 a22 a26 a28 m30 self31 g32 call34 callkw37 : Val) (kw36 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_eof_written" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt24) = .ok a26 rt25) →
    (a26 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt25) = .ok a28 rt27) →
    (a28 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_loop_writing" (rt27) = .ok (m30, self31) rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "bytes" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [arg1]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (kwNames (k_4) (rt35) = .ok kw36 (rt35)) →
    (methodParts (m30) (rt35) = .ok none (rt35)) →
    (isFunction (m30) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [call34]) kw36 (rt35) = .ok callkw37 rt38) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt27 rt30 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 a22 a26 a28 ev29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_eof_written" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt24) = .ok a26 rt25) →
    (a26 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt25) = .ok a28 rt27) →
    (a28 ≠ .none) →
    (∀ ctx, doRaise om ctx (.cls "AssertionError") (Val.null) (rt27) = .error (.exc ev29) rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .error (.exc (ev29)) (excFinalRt P { f with instrPtr := 259 } (ev29) (rt30))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt27 rt30 rt31 rt33 rt37 rt38 rt42 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 a22 a26 a28 a32 m34 self35 call36 m39 self40 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_eof_written" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt24) = .ok a26 rt25) →
    (a26 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok true rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getMethod ctx (a32) "extend" (rt31) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [arg1]) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt37) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) []) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt24 rt25 rt27 rt30 rt32 rt34 rt35 rt36 rt40 : Rt) (k_4 g1 arg1 g3 g5 g7 call9 arg0 a14 a18 a22 a26 a28 g31 call33 m37 self38 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_eof_written" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.isTrue ctx (a14) (rt13) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt17) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt24) = .ok a26 rt25) →
    (a26 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok false rt30) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "bytearray" r = .ok g31 { r with rt := rt32 }) →
    (methodParts (g31) (rt32) = .ok none (rt32)) →
    (isFunction (g31) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) [arg1]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (call33) (rt34) = .ok () rt35) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt35) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) []) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_wp : w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_code : Code :=
{
  name := "_force_close"
  qualname := "_ProactorDatagramTransport._force_close"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.int (0)]
  names := #["_buffer_size", "super", "_force_close"]
  localsplusnames := #["self", "exc", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (cf2 arg0 g4 dv6 sup8 sa10 arg1 call12 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "_force_close" (rt9) = .ok sa10 rt11) →
    (methodParts (sa10) (rt11) = .ok none (rt11)) →
    (isFunction (sa10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [arg1]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_wp : w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_spec := by
  unfold w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17p-Lib-asyncio-base-subprocess-py-WriteSubprocessPipeProto-connection-lost"
    pyFile := "Lib/asyncio/base_subprocess.py"
    pyFns := ["WriteSubprocessPipeProto.connection_lost"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5db265fa980feb79)."
    source := "Lib/asyncio/base_subprocess.py:WriteSubprocessPipeProto.connection_lost"
    status := .proven
    prop := ``w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_spec
    thm := some ``w17p_Lib_asyncio_base_subprocess_py_WriteSubprocessPipeProto_connection_lost_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-base-tasks-py--task-repr-info"
    pyFile := "Lib/asyncio/base_tasks.py"
    pyFns := ["_task_repr_info"]
    statement := "Certified bytecode WP with E37 blind external spec (10/14 non-trivial mutants killed, 13 paths, sha256=d676191566a4acab)."
    source := "Lib/asyncio/base_tasks.py:_task_repr_info"
    status := .proven
    prop := ``w17p_Lib_asyncio_base_tasks_py__task_repr_info_spec
    thm := some ``w17p_Lib_asyncio_base_tasks_py__task_repr_info_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py-Handle---init--"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["Handle.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 6 paths, sha256=b5effa0b0e47ece7)."
    source := "Lib/asyncio/events.py:Handle.__init__"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py_Handle___init___spec
    thm := some ``w17p_Lib_asyncio_events_py_Handle___init___wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py-Handle--repr-info"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["Handle._repr_info"]
    statement := "Certified bytecode WP with E37 blind external spec (6/10 non-trivial mutants killed, 9 paths, sha256=ba54221eb8211f3d)."
    source := "Lib/asyncio/events.py:Handle._repr_info"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py_Handle__repr_info_spec
    thm := some ``w17p_Lib_asyncio_events_py_Handle__repr_info_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py--ThreadSafeHandle--run"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["_ThreadSafeHandle._run"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=8d7dd0d55510dcef)."
    source := "Lib/asyncio/events.py:_ThreadSafeHandle._run"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_spec
    thm := some ``w17p_Lib_asyncio_events_py__ThreadSafeHandle__run_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py-TimerHandle---init--"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["TimerHandle.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=5f7951d12d85327d)."
    source := "Lib/asyncio/events.py:TimerHandle.__init__"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py_TimerHandle___init___spec
    thm := some ``w17p_Lib_asyncio_events_py_TimerHandle___init___wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py-TimerHandle--repr-info"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["TimerHandle._repr_info"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=76ef196803018482)."
    source := "Lib/asyncio/events.py:TimerHandle._repr_info"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py_TimerHandle__repr_info_spec
    thm := some ``w17p_Lib_asyncio_events_py_TimerHandle__repr_info_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py-TimerHandle-cancel"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["TimerHandle.cancel"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=1b0c6d4e7b238a7a)."
    source := "Lib/asyncio/events.py:TimerHandle.cancel"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py_TimerHandle_cancel_spec
    thm := some ``w17p_Lib_asyncio_events_py_TimerHandle_cancel_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py--BaseDefaultEventLoopPolicy-set-event-loop"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["_BaseDefaultEventLoopPolicy.set_event_loop"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 5 paths, sha256=26b6e896663dfb42)."
    source := "Lib/asyncio/events.py:_BaseDefaultEventLoopPolicy.set_event_loop"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_spec
    thm := some ``w17p_Lib_asyncio_events_py__BaseDefaultEventLoopPolicy_set_event_loop_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py--init-event-loop-policy"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["_init_event_loop_policy"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 2 paths, sha256=74cab2a0446a436b)."
    source := "Lib/asyncio/events.py:_init_event_loop_policy"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py__init_event_loop_policy_spec
    thm := some ``w17p_Lib_asyncio_events_py__init_event_loop_policy_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py--set-event-loop-policy"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["_set_event_loop_policy"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 4 paths, sha256=427752ce129f5d19)."
    source := "Lib/asyncio/events.py:_set_event_loop_policy"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py__set_event_loop_policy_spec
    thm := some ``w17p_Lib_asyncio_events_py__set_event_loop_policy_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-events-py-on-fork"
    pyFile := "Lib/asyncio/events.py"
    pyFns := ["on_fork"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=90081000407dd153)."
    source := "Lib/asyncio/events.py:on_fork"
    status := .proven
    prop := ``w17p_Lib_asyncio_events_py_on_fork_spec
    thm := some ``w17p_Lib_asyncio_events_py_on_fork_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-format-helpers-py--get-function-source"
    pyFile := "Lib/asyncio/format_helpers.py"
    pyFns := ["_get_function_source"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 5 paths, sha256=b2d1d22bc2b796d1)."
    source := "Lib/asyncio/format_helpers.py:_get_function_source"
    status := .proven
    prop := ``w17p_Lib_asyncio_format_helpers_py__get_function_source_spec
    thm := some ``w17p_Lib_asyncio_format_helpers_py__get_function_source_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-format-helpers-py--format-callback-source"
    pyFile := "Lib/asyncio/format_helpers.py"
    pyFns := ["_format_callback_source"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 3 paths, sha256=fbcd4d3dc15d5c8f)."
    source := "Lib/asyncio/format_helpers.py:_format_callback_source"
    status := .proven
    prop := ``w17p_Lib_asyncio_format_helpers_py__format_callback_source_spec
    thm := some ``w17p_Lib_asyncio_format_helpers_py__format_callback_source_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-format-helpers-py-extract-stack"
    pyFile := "Lib/asyncio/format_helpers.py"
    pyFns := ["extract_stack"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 7 paths, sha256=fdafda52de3b1b9d)."
    source := "Lib/asyncio/format_helpers.py:extract_stack"
    status := .proven
    prop := ``w17p_Lib_asyncio_format_helpers_py_extract_stack_spec
    thm := some ``w17p_Lib_asyncio_format_helpers_py_extract_stack_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-futures-py--convert-future-exc"
    pyFile := "Lib/asyncio/futures.py"
    pyFns := ["_convert_future_exc"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=aa87ec72221c4ecd)."
    source := "Lib/asyncio/futures.py:_convert_future_exc"
    status := .proven
    prop := ``w17p_Lib_asyncio_futures_py__convert_future_exc_spec
    thm := some ``w17p_Lib_asyncio_futures_py__convert_future_exc_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-futures-py-wrap-future"
    pyFile := "Lib/asyncio/futures.py"
    pyFns := ["wrap_future"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 5 paths, sha256=880cbe34f7b04229)."
    source := "Lib/asyncio/futures.py:wrap_future"
    status := .proven
    prop := ``w17p_Lib_asyncio_futures_py_wrap_future_spec
    thm := some ``w17p_Lib_asyncio_futures_py_wrap_future_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-graph-py-capture-call-graph"
    pyFile := "Lib/asyncio/graph.py"
    pyFns := ["capture_call_graph"]
    statement := "Certified bytecode WP with E37 blind external spec (13/16 non-trivial mutants killed, 7 paths, sha256=8dd243ad2b01bc60)."
    source := "Lib/asyncio/graph.py:capture_call_graph"
    status := .proven
    prop := ``w17p_Lib_asyncio_graph_py_capture_call_graph_spec
    thm := some ``w17p_Lib_asyncio_graph_py_capture_call_graph_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-locks-py-Lock---init--"
    pyFile := "Lib/asyncio/locks.py"
    pyFns := ["Lock.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=58cb271de9b32ba1)."
    source := "Lib/asyncio/locks.py:Lock.__init__"
    status := .proven
    prop := ``w17p_Lib_asyncio_locks_py_Lock___init___spec
    thm := some ``w17p_Lib_asyncio_locks_py_Lock___init___wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-locks-py-Condition---init--"
    pyFile := "Lib/asyncio/locks.py"
    pyFns := ["Condition.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=577fd79f202cbd03)."
    source := "Lib/asyncio/locks.py:Condition.__init__"
    status := .proven
    prop := ``w17p_Lib_asyncio_locks_py_Condition___init___spec
    thm := some ``w17p_Lib_asyncio_locks_py_Condition___init___wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-locks-py-Condition--notify"
    pyFile := "Lib/asyncio/locks.py"
    pyFns := ["Condition._notify"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 2 paths, sha256=1e7d3f7ebb8a6848)."
    source := "Lib/asyncio/locks.py:Condition._notify"
    status := .proven
    prop := ``w17p_Lib_asyncio_locks_py_Condition__notify_spec
    thm := some ``w17p_Lib_asyncio_locks_py_Condition__notify_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-mixins-py--LoopBoundMixin--get-loop"
    pyFile := "Lib/asyncio/mixins.py"
    pyFns := ["_LoopBoundMixin._get_loop"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 7 paths, sha256=34f0764e16e5f444)."
    source := "Lib/asyncio/mixins.py:_LoopBoundMixin._get_loop"
    status := .proven
    prop := ``w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_spec
    thm := some ``w17p_Lib_asyncio_mixins_py__LoopBoundMixin__get_loop_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--set-socket-extra"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_set_socket_extra"]
    statement := "Certified bytecode WP with E37 blind external spec (6/10 non-trivial mutants killed, 3 paths, sha256=727956e13f3107fa)."
    source := "Lib/asyncio/proactor_events.py:_set_socket_extra"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__set_socket_extra_spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__set_socket_extra_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--ProactorBasePipeTransport---init--"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorBasePipeTransport.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 5 paths, sha256=8f600bdff2b6c3bc)."
    source := "Lib/asyncio/proactor_events.py:_ProactorBasePipeTransport.__init__"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___init___wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--ProactorBasePipeTransport---del--"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorBasePipeTransport.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=34ea0833a3aade33)."
    source := "Lib/asyncio/proactor_events.py:_ProactorBasePipeTransport.__del__"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport___del___wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--ProactorBasePipeTransport--fatal-error"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorBasePipeTransport._fatal_error"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 4 paths, sha256=fe112eae2d67c246)."
    source := "Lib/asyncio/proactor_events.py:_ProactorBasePipeTransport._fatal_error"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__fatal_error_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--ProactorBasePipeTransport--force-close"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorBasePipeTransport._force_close"]
    statement := "Certified bytecode WP with E37 blind external spec (7/10 non-trivial mutants killed, 15 paths, sha256=6a1a92c35c33b990)."
    source := "Lib/asyncio/proactor_events.py:_ProactorBasePipeTransport._force_close"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__ProactorBasePipeTransport__force_close_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--ProactorReadPipeTransport---init--"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorReadPipeTransport.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=8fbb91f2521a5918)."
    source := "Lib/asyncio/proactor_events.py:_ProactorReadPipeTransport.__init__"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__ProactorReadPipeTransport___init___wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--ProactorBaseWritePipeTransport-write"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorBaseWritePipeTransport.write"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 9 paths, sha256=cb824953182b6184)."
    source := "Lib/asyncio/proactor_events.py:_ProactorBaseWritePipeTransport.write"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__ProactorBaseWritePipeTransport_write_wp },
  { id := "bytecode-wp-w17p-Lib-asyncio-proactor-events-py--ProactorDatagramTransport--force-close"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorDatagramTransport._force_close"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=023bf0a7e4a795e5)."
    source := "Lib/asyncio/proactor_events.py:_ProactorDatagramTransport._force_close"
    status := .proven
    prop := ``w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_spec
    thm := some ``w17p_Lib_asyncio_proactor_events_py__ProactorDatagramTransport__force_close_wp }
]

end PyLean.Bytecode.Wave17p
