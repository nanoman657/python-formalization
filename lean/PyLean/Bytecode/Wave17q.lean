import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17q): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17q

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code : Code :=
{
  name := "sendto"
  qualname := "_ProactorDatagramTransport.sendto"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "data argument must be bytes-like object (%r)", .str "Invalid address: must be None or ", .str "socket.sendto() raised exception."]
  names := #["isinstance", "bytes", "bytearray", "memoryview", "TypeError", "type", "_address", "ValueError", "_conn_lost", "constants", "LOG_THRESHOLD_FOR_CONNLOST_WRITES", "logger", "warning", "_buffer", "append", "_buffer_size", "len", "_header_size", "_write_fut", "_loop_writing", "_maybe_pause_protocol"]
  localsplusnames := #["self", "data", "addr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 99 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (g1 arg1 g3 g5 g7 call9 g13 g15 call17 call19 ev21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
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
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str "data argument must be bytes-like object (%r)", call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call19) (Val.null) (rt20) = .error (.exc ev21) rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev21)) (excFinalRt P { f with instrPtr := 55 } (ev21) (rt22))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt20 rt21 rt24 rt26 rt28 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 arg2 a16 g19 a22 fmt23 call25 ev27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.contains ctx (.ref (rt15).heap.size) (arg2) ({ rt15 with heap := (rt15).heap.push (.tuple ([.none, a16] : List Val).toArray) }) = .ok false rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "ValueError" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt20) = .ok a22 rt21) →
    (∀ sv, (a22) ≠ .str sv) →
    (∀ ctx, om.format ctx (a22) .null (rt21) = .ok fmt23 rt24) →
    (methodParts (g19) (rt24) = .ok none (rt24)) →
    (isFunction (g19) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [.str (String.join (([Val.str "Invalid address: must be None or ", fmt23] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call25) (Val.null) (rt26) = .error (.exc ev27) rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .error (.exc (ev27)) (excFinalRt P { f with instrPtr := 112 } (ev27) (rt28))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt25 rt27 rt29 rt30 rt33 rt35 rt36 rt39 rt41 rt42 rt43 rt45 rt49 rt50 rt54 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 a16 a20 m22 self23 g24 call26 arg2 call28 a31 g32 call34 a37 res38 res40 a44 m46 self47 call48 m51 self52 call53 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "append" (rt19) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "bytes" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg1]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m22) ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) }) = .ok none ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) })) →
    (isFunction (m22) ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) }) = .ok false ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [.ref (rt27).heap.size]) [] ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) }) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt29) = .ok a31 rt30) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "len" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [arg1]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.binaryOp ctx 0 (call34) (a37) (rt36) = .ok res38 rt39) →
    (∀ ctx, om.binaryOp ctx 13 (a31) (res38) (rt39) = .ok res40 rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res40) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt42) = .ok a44 rt43) →
    (a44 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_loop_writing" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt49) = .ok (m51, self52) rt50) →
    (methodParts (m51) (rt50) = .ok none (rt50)) →
    (isFunction (m51) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m51) (withSelf (self52) []) [] (rt50) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt25 rt27 rt29 rt30 rt33 rt35 rt36 rt39 rt41 rt42 rt43 rt45 rt49 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 a16 a20 m22 self23 g24 call26 arg2 call28 a31 g32 call34 a37 res38 res40 a44 m46 self47 call48 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "append" (rt19) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "bytes" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg1]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m22) ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) }) = .ok none ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) })) →
    (isFunction (m22) ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) }) = .ok false ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [.ref (rt27).heap.size]) [] ({ rt27 with heap := (rt27).heap.push (.tuple ([call26, arg2] : List Val).toArray) }) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt29) = .ok a31 rt30) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "len" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [arg1]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.binaryOp ctx 0 (call34) (a37) (rt36) = .ok res38 rt39) →
    (∀ ctx, om.binaryOp ctx 13 (a31) (res38) (rt39) = .ok res40 rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res40) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt42) = .ok a44 rt43) →
    (a44 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt22 rt23 rt25 rt29 rt31 rt33 rt34 rt37 rt39 rt40 rt43 rt45 rt46 rt47 rt49 rt53 rt54 rt58 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 a16 a20 a24 m26 self27 g28 call30 arg2 call32 a35 g36 call38 a41 res42 res44 a48 m50 self51 call52 m55 self56 call57 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok false rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "append" (rt23) = .ok (m26, self27) rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "bytes" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg1]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (methodParts (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok none ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (isFunction (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok false ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.ref (rt31).heap.size]) [] ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt33) = .ok a35 rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "len" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [arg1]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.binaryOp ctx 0 (call38) (a41) (rt40) = .ok res42 rt43) →
    (∀ ctx, om.binaryOp ctx 13 (a35) (res42) (rt43) = .ok res44 rt45) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res44) (rt45) = .ok () rt46) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt46) = .ok a48 rt47) →
    (a48 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_loop_writing" (rt47) = .ok (m50, self51) rt49) →
    (methodParts (m50) (rt49) = .ok none (rt49)) →
    (isFunction (m50) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) []) [] (rt49) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt53) = .ok (m55, self56) rt54) →
    (methodParts (m55) (rt54) = .ok none (rt54)) →
    (isFunction (m55) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m55) (withSelf (self56) []) [] (rt54) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt22 rt23 rt25 rt29 rt31 rt33 rt34 rt37 rt39 rt40 rt43 rt45 rt46 rt47 rt49 rt53 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 a16 a20 a24 m26 self27 g28 call30 arg2 call32 a35 g36 call38 a41 res42 res44 a48 m50 self51 call52 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok false rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "append" (rt23) = .ok (m26, self27) rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "bytes" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg1]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (methodParts (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok none ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (isFunction (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok false ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.ref (rt31).heap.size]) [] ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt33) = .ok a35 rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "len" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [arg1]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.binaryOp ctx 0 (call38) (a41) (rt40) = .ok res42 rt43) →
    (∀ ctx, om.binaryOp ctx 13 (a35) (res42) (rt43) = .ok res44 rt45) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res44) (rt45) = .ok () rt46) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt46) = .ok a48 rt47) →
    (a48 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt47) = .ok (m50, self51) rt49) →
    (methodParts (m50) (rt49) = .ok none (rt49)) →
    (isFunction (m50) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) []) [] (rt49) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt22 rt23 rt25 rt29 rt31 rt33 rt34 rt37 rt39 rt40 rt43 rt45 rt46 rt47 rt49 rt53 rt54 rt58 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 arg2 a16 a20 a24 m26 self27 g28 call30 call32 a35 g36 call38 a41 res42 res44 a48 m50 self51 call52 m55 self56 call57 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.contains ctx (.ref (rt15).heap.size) (arg2) ({ rt15 with heap := (rt15).heap.push (.tuple ([.none, a16] : List Val).toArray) }) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok false rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "append" (rt23) = .ok (m26, self27) rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "bytes" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg1]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (methodParts (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok none ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (isFunction (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok false ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.ref (rt31).heap.size]) [] ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt33) = .ok a35 rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "len" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [arg1]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.binaryOp ctx 0 (call38) (a41) (rt40) = .ok res42 rt43) →
    (∀ ctx, om.binaryOp ctx 13 (a35) (res42) (rt43) = .ok res44 rt45) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res44) (rt45) = .ok () rt46) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt46) = .ok a48 rt47) →
    (a48 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_loop_writing" (rt47) = .ok (m50, self51) rt49) →
    (methodParts (m50) (rt49) = .ok none (rt49)) →
    (isFunction (m50) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) []) [] (rt49) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt53) = .ok (m55, self56) rt54) →
    (methodParts (m55) (rt54) = .ok none (rt54)) →
    (isFunction (m55) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m55) (withSelf (self56) []) [] (rt54) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 62) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt22 rt23 rt25 rt29 rt31 rt33 rt34 rt37 rt39 rt40 rt43 rt45 rt46 rt47 rt49 rt53 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 arg2 a16 a20 a24 m26 self27 g28 call30 call32 a35 g36 call38 a41 res42 res44 a48 m50 self51 call52 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.contains ctx (.ref (rt15).heap.size) (arg2) ({ rt15 with heap := (rt15).heap.push (.tuple ([.none, a16] : List Val).toArray) }) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok false rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "append" (rt23) = .ok (m26, self27) rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "bytes" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg1]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (methodParts (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok none ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (isFunction (m26) ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok false ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.ref (rt31).heap.size]) [] ({ rt31 with heap := (rt31).heap.push (.tuple ([call30, arg2] : List Val).toArray) }) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt33) = .ok a35 rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "len" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [arg1]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.binaryOp ctx 0 (call38) (a41) (rt40) = .ok res42 rt43) →
    (∀ ctx, om.binaryOp ctx 13 (a35) (res42) (rt43) = .ok res44 rt45) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res44) (rt45) = .ok () rt46) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt46) = .ok a48 rt47) →
    (a48 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt47) = .ok (m50, self51) rt49) →
    (methodParts (m50) (rt49) = .ok none (rt49)) →
    (isFunction (m50) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) []) [] (rt49) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt22 rt23 rt26 rt27 rt29 rt33 rt35 rt37 rt38 rt41 rt43 rt44 rt47 rt49 rt50 rt51 rt53 rt57 rt58 rt62 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 arg2 a16 a20 a24 a28 m30 self31 g32 call34 call36 a39 g40 call42 a45 res46 res48 a52 m54 self55 call56 m59 self60 call61 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.contains ctx (.ref (rt15).heap.size) (arg2) ({ rt15 with heap := (rt15).heap.push (.tuple ([.none, a16] : List Val).toArray) }) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok false rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "append" (rt27) = .ok (m30, self31) rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "bytes" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [arg1]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (methodParts (m30) ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) }) = .ok none ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) })) →
    (isFunction (m30) ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) }) = .ok false ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [.ref (rt35).heap.size]) [] ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) }) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt37) = .ok a39 rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "len" r = .ok g40 { r with rt := rt41 }) →
    (methodParts (g40) (rt41) = .ok none (rt41)) →
    (isFunction (g40) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) [arg1]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt43) = .ok a45 rt44) →
    (∀ ctx, om.binaryOp ctx 0 (call42) (a45) (rt44) = .ok res46 rt47) →
    (∀ ctx, om.binaryOp ctx 13 (a39) (res46) (rt47) = .ok res48 rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res48) (rt49) = .ok () rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt50) = .ok a52 rt51) →
    (a52 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_loop_writing" (rt51) = .ok (m54, self55) rt53) →
    (methodParts (m54) (rt53) = .ok none (rt53)) →
    (isFunction (m54) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) []) [] (rt53) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt57) = .ok (m59, self60) rt58) →
    (methodParts (m59) (rt58) = .ok none (rt58)) →
    (isFunction (m59) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m59) (withSelf (self60) []) [] (rt58) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt62 with pyRecursionRemaining := (rt62).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt19 rt22 rt23 rt26 rt27 rt29 rt33 rt35 rt37 rt38 rt41 rt43 rt44 rt47 rt49 rt50 rt51 rt53 rt57 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a14 arg2 a16 a20 a24 a28 m30 self31 g32 call34 call36 a39 g40 call42 a45 res46 res48 a52 m54 self55 call56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytearray" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "memoryview" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (isFunction (g1) ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple ([g3, g5, g7] : List Val).toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt12) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.contains ctx (.ref (rt15).heap.size) (arg2) ({ rt15 with heap := (rt15).heap.push (.tuple ([.none, a16] : List Val).toArray) }) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.isTrue ctx (a20) (rt19) = .ok true rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "_address" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok false rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "append" (rt27) = .ok (m30, self31) rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "bytes" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [arg1]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (methodParts (m30) ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) }) = .ok none ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) })) →
    (isFunction (m30) ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) }) = .ok false ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [.ref (rt35).heap.size]) [] ({ rt35 with heap := (rt35).heap.push (.tuple ([call34, arg2] : List Val).toArray) }) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt37) = .ok a39 rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "len" r = .ok g40 { r with rt := rt41 }) →
    (methodParts (g40) (rt41) = .ok none (rt41)) →
    (isFunction (g40) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) [arg1]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_header_size" (rt43) = .ok a45 rt44) →
    (∀ ctx, om.binaryOp ctx 0 (call42) (a45) (rt44) = .ok res46 rt47) →
    (∀ ctx, om.binaryOp ctx 13 (a39) (res46) (rt47) = .ok res48 rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res48) (rt49) = .ok () rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_fut" (rt50) = .ok a52 rt51) →
    (a52 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt51) = .ok (m54, self55) rt53) →
    (methodParts (m54) (rt53) = .ok none (rt53)) →
    (isFunction (m54) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) []) [] (rt53) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 62) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_wp : w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_spec := by
  unfold w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_spec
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
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___code : Code :=
{
  name := "__init__"
  qualname := "BaseProactorEventLoop.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 4
  consts := #[.str "Using proactor: %s"]
  names := #["super", "__init__", "logger", "debug", "__class__", "__name__", "_proactor", "_selector", "_self_reading_future", "_accept_futures", "set_loop", "_make_self_pipe", "threading", "current_thread", "main_thread", "signal", "set_wakeup_fd", "_csock", "fileno"]
  localsplusnames := #["self", "proactor", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 49 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___code) →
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
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt19 rt22 rt23 rt24 rt25 rt27 rt28 rt29 rt30 rt34 rt35 rt39 rt41 rt42 rt45 rt47 rt48 rt51 rt53 rt54 rt56 rt58 rt62 rt64 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 call11 g13 a16 arg1 a18 a20 call21 mp26 m31 self32 call33 m36 self37 call38 g40 a43 call44 g46 a49 call50 g52 a55 a57 m59 self60 call61 call63 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___code) →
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
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "logger" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "debug" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (arg1) "__class__" (rt15) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (a18) "__name__" (rt17) = .ok a20 rt19) →
    (methodParts (a16) (rt19) = .ok none (rt19)) →
    (isFunction (a16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [.str "Using proactor: %s", a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_proactor" (arg1) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_selector" (arg1) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_self_reading_future" (.none) (rt24) = .ok () rt25) →
    (mkDict (rt25) = .ok mp26 rt27) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp26) : RM Unit) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_accept_futures" (mp26) (rt28) = .ok () rt29) →
    (∀ ctx, om.getMethod ctx (arg1) "set_loop" (rt29) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [arg0]) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_make_self_pipe" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "threading" r = .ok g40 { r with rt := rt41 }) →
    (∀ ctx, om.getAttr ctx (g40) "current_thread" (rt41) = .ok a43 rt42) →
    (methodParts (a43) (rt42) = .ok none (rt42)) →
    (isFunction (a43) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (a43) (withSelf (.null) []) [] (rt42) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "threading" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.getAttr ctx (g46) "main_thread" (rt47) = .ok a49 rt48) →
    (methodParts (a49) (rt48) = .ok none (rt48)) →
    (isFunction (a49) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (a49) (withSelf (.null) []) [] (rt48) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (((((if pyIs (rt51) (call44) (call50) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt51 → loadGlobal e "signal" r = .ok g52 { r with rt := rt53 }) →
    (∀ ctx, om.getAttr ctx (g52) "set_wakeup_fd" (rt53) = .ok a55 rt54) →
    (∀ ctx, om.getAttr ctx (arg0) "_csock" (rt54) = .ok a57 rt56) →
    (∀ ctx, om.getMethod ctx (a57) "fileno" (rt56) = .ok (m59, self60) rt58) →
    (methodParts (m59) (rt58) = .ok none (rt58)) →
    (isFunction (m59) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m59) (withSelf (self60) []) [] (rt58) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (methodParts (a55) (rt62) = .ok none (rt62)) →
    (isFunction (a55) (rt62) = .ok false (rt62)) →
    (∀ ctx, om.call ctx (a55) (withSelf (.null) [call61]) [] (rt62) = .ok call63 rt64) →
    (rt64.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt64 with pyRecursionRemaining := (rt64).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt19 rt22 rt23 rt24 rt25 rt27 rt28 rt29 rt30 rt34 rt35 rt39 rt41 rt42 rt45 rt47 rt48 rt51 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 call11 g13 a16 arg1 a18 a20 call21 mp26 m31 self32 call33 m36 self37 call38 g40 a43 call44 g46 a49 call50 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___code) →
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
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "logger" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "debug" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (arg1) "__class__" (rt15) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (a18) "__name__" (rt17) = .ok a20 rt19) →
    (methodParts (a16) (rt19) = .ok none (rt19)) →
    (isFunction (a16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [.str "Using proactor: %s", a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_proactor" (arg1) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_selector" (arg1) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_self_reading_future" (.none) (rt24) = .ok () rt25) →
    (mkDict (rt25) = .ok mp26 rt27) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp26) : RM Unit) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "_accept_futures" (mp26) (rt28) = .ok () rt29) →
    (∀ ctx, om.getMethod ctx (arg1) "set_loop" (rt29) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [arg0]) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_make_self_pipe" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "threading" r = .ok g40 { r with rt := rt41 }) →
    (∀ ctx, om.getAttr ctx (g40) "current_thread" (rt41) = .ok a43 rt42) →
    (methodParts (a43) (rt42) = .ok none (rt42)) →
    (isFunction (a43) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (a43) (withSelf (.null) []) [] (rt42) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "threading" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.getAttr ctx (g46) "main_thread" (rt47) = .ok a49 rt48) →
    (methodParts (a49) (rt48) = .ok none (rt48)) →
    (isFunction (a49) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (a49) (withSelf (.null) []) [] (rt48) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (((((if pyIs (rt51) (call44) (call50) then 1 else 0) ^^^ 0) != 0)) = false) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___wp : w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___spec := by
  unfold w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_code : Code :=
{
  name := "close"
  qualname := "BaseProactorEventLoop.close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.str "Cannot close a running event loop"]
  names := #["is_running", "RuntimeError", "is_closed", "threading", "current_thread", "main_thread", "signal", "set_wakeup_fd", "_stop_accept_futures", "_close_self_pipe", "_proactor", "close", "_selector", "super"]
  localsplusnames := #["self", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt11 rt13 rt15 : Rt) (cf2 arg0 m4 self5 call6 g10 call12 ev14 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "RuntimeError" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [.str "Cannot close a running event loop"]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call12) (Val.null) (rt13) = .error (.exc ev14) rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev14)) (excFinalRt P { f with instrPtr := 35 } (ev14) (rt15))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt10 rt14 rt16 : Rt) (cf2 arg0 m4 self5 call6 m11 self12 call13 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "is_closed" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt10 rt14 rt16 rt18 rt19 rt22 rt24 rt25 rt28 rt30 rt31 rt34 rt35 rt39 rt40 rt44 rt45 rt47 rt51 rt52 rt53 rt55 rt57 rt59 rt61 rt63 : Rt) (cf2 arg0 m4 self5 call6 m11 self12 call13 g17 a20 call21 g23 a26 call27 g29 a32 call33 m36 self37 call38 m41 self42 call43 a46 m48 self49 call50 g54 dv56 sup58 sa60 call62 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "is_closed" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "threading" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "current_thread" (rt18) = .ok a20 rt19) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) []) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "threading" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "main_thread" (rt24) = .ok a26 rt25) →
    (methodParts (a26) (rt25) = .ok none (rt25)) →
    (isFunction (a26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) []) [] (rt25) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (((((if pyIs (rt28) (call21) (call27) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "signal" r = .ok g29 { r with rt := rt30 }) →
    (∀ ctx, om.getAttr ctx (g29) "set_wakeup_fd" (rt30) = .ok a32 rt31) →
    (methodParts (a32) (rt31) = .ok none (rt31)) →
    (isFunction (a32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (a32) (withSelf (.null) [.int (-1)]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_stop_accept_futures" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_close_self_pipe" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_proactor" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.getMethod ctx (a46) "close" (rt45) = .ok (m48, self49) rt47) →
    (methodParts (m48) (rt47) = .ok none (rt47)) →
    (isFunction (m48) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) []) [] (rt47) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_proactor" (.none) (rt51) = .ok () rt52) →
    (∀ ctx, om.setAttr ctx (arg0) "_selector" (.none) (rt52) = .ok () rt53) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt53 → loadGlobal e "super" r = .ok g54 { r with rt := rt55 }) →
    (cellGet (cf2) (rt55) = .ok dv56 rt57) →
    (dv56 ≠ .null) →
    (∀ ctx, om.call ctx (g54) (if (45 &&& 2 != 0) || (g54 == .cls "super") then [dv56, arg0] else []) [] (rt57) = .ok sup58 rt59) →
    (∀ ctx, om.getAttr ctx (sup58) "close" (rt59) = .ok sa60 rt61) →
    (methodParts (sa60) (rt61) = .ok none (rt61)) →
    (isFunction (sa60) (rt61) = .ok false (rt61)) →
    (∀ ctx, om.call ctx (sa60) (withSelf (.null) []) [] (rt61) = .ok call62 rt63) →
    (rt63.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt10 rt14 rt16 rt18 rt19 rt22 rt24 rt25 rt28 rt29 rt33 rt34 rt38 rt39 rt41 rt45 rt46 rt47 rt49 rt51 rt53 rt55 rt57 : Rt) (cf2 arg0 m4 self5 call6 m11 self12 call13 g17 a20 call21 g23 a26 call27 m30 self31 call32 m35 self36 call37 a40 m42 self43 call44 g48 dv50 sup52 sa54 call56 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "is_closed" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "threading" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "current_thread" (rt18) = .ok a20 rt19) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) []) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "threading" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "main_thread" (rt24) = .ok a26 rt25) →
    (methodParts (a26) (rt25) = .ok none (rt25)) →
    (isFunction (a26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) []) [] (rt25) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (((((if pyIs (rt28) (call21) (call27) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getMethod ctx (arg0) "_stop_accept_futures" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_close_self_pipe" (rt33) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) []) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_proactor" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.getMethod ctx (a40) "close" (rt39) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) []) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_proactor" (.none) (rt45) = .ok () rt46) →
    (∀ ctx, om.setAttr ctx (arg0) "_selector" (.none) (rt46) = .ok () rt47) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt47 → loadGlobal e "super" r = .ok g48 { r with rt := rt49 }) →
    (cellGet (cf2) (rt49) = .ok dv50 rt51) →
    (dv50 ≠ .null) →
    (∀ ctx, om.call ctx (g48) (if (45 &&& 2 != 0) || (g48 == .cls "super") then [dv50, arg0] else []) [] (rt51) = .ok sup52 rt53) →
    (∀ ctx, om.getAttr ctx (sup52) "close" (rt53) = .ok sa54 rt55) →
    (methodParts (sa54) (rt55) = .ok none (rt55)) →
    (isFunction (sa54) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (sa54) (withSelf (.null) []) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_wp : w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_spec := by
  unfold w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_code (k_3 : Val) : Code :=
{
  name := "_write_to_self"
  qualname := "BaseProactorEventLoop._write_to_self"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .bytes [0], .str "Fail to write a null byte into the self-pipe socket", k_3]
  names := #["_csock", "send", "OSError", "_debug", "logger", "debug"]
  localsplusnames := #["self", "csock"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[149, 17, 40, 0, 168, 53, 65, 36, 3, 193, 35, 1, 65, 36, 3]
}

def w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_csock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_3 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_csock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (k_3 arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_csock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (a2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (a2) "send" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.bytes [0]]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_wp : w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_spec := by
  unfold w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_queues_py_Queue___init___code : Code :=
{
  name := "__init__"
  qualname := "Queue.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.int (0)]
  names := #["_maxsize", "collections", "deque", "_getters", "_putters", "_unfinished_tasks", "locks", "Event", "_finished", "set", "_init", "_is_shutdown"]
  localsplusnames := #["self", "maxsize"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_queues_py_Queue___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_maxsize" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt7 rt8 rt10 rt11 rt14 rt15 rt16 rt18 rt19 rt22 rt23 rt24 rt26 rt30 rt31 rt35 rt36 : Rt) (arg1 arg0 g2 a5 call6 g9 a12 call13 g17 a20 call21 a25 m27 self28 call29 m32 self33 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_maxsize" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "collections" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (g2) "deque" (rt3) = .ok a5 rt4) →
    (methodParts (a5) (rt4) = .ok none (rt4)) →
    (isFunction (a5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (a5) (withSelf (.null) []) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_getters" (call6) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "collections" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "deque" (rt10) = .ok a12 rt11) →
    (methodParts (a12) (rt11) = .ok none (rt11)) →
    (isFunction (a12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a12) (withSelf (.null) []) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_putters" (call13) (rt14) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_unfinished_tasks" (Val.int 0) (rt15) = .ok () rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "locks" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "Event" (rt18) = .ok a20 rt19) →
    (methodParts (a20) (rt19) = .ok none (rt19)) →
    (isFunction (a20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) []) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_finished" (call21) (rt22) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "_finished" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "set" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_init" (rt30) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [arg1]) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_is_shutdown" (.bool false) (rt35) = .ok () rt36) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_queues_py_Queue___init___wp : w17q_Lib_asyncio_queues_py_Queue___init___spec := by
  unfold w17q_Lib_asyncio_queues_py_Queue___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_queues_py_Queue__wakeup_next_code : Code :=
{
  name := "_wakeup_next"
  qualname := "Queue._wakeup_next"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["popleft", "done", "set_result"]
  localsplusnames := #["self", "waiters", "waiter"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_queues_py_Queue__wakeup_next_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue__wakeup_next_code) →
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
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue__wakeup_next_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 rt15 rt19 : Rt) (arg1 m4 self5 call6 m9 self10 call11 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue__wakeup_next_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg1) "popleft" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call6) "done" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ ctx, om.getMethod ctx (call6) "set_result" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [.none]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 rt16 : Rt) (arg1 m4 self5 call6 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue__wakeup_next_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg1) "popleft" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call6) "done" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    ((rt14).pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 rt16 rt17 rt21 rt22 rt26 rt28 rt29 rt33 : Rt) (arg1 m4 self5 call6 m9 self10 call11 m18 self19 call20 m23 self24 call25 m30 self31 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue__wakeup_next_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg1) "popleft" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call6) "done" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    ((rt14).pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg1) (rt14) = .ok true rt16) →
    (∀ ctx, om.getMethod ctx (arg1) "popleft" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call20) "done" (rt21) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok false rt28) →
    (∀ ctx, om.getMethod ctx (call20) "set_result" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [.none]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_queues_py_Queue__wakeup_next_wp : w17q_Lib_asyncio_queues_py_Queue__wakeup_next_spec := by
  unfold w17q_Lib_asyncio_queues_py_Queue__wakeup_next_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_queues_py_Queue___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Queue.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "<", .str " at ", .str "#x", .str " ", .str ">"]
  names := #["type", "__name__", "id", "_format"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .FORMAT_WITH_SPEC, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_queues_py_Queue___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt15 rt19 rt21 : Rt) (g1 arg0 call3 a6 fmt7 g9 call11 fmt13 m16 self17 call18 fmt20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_queues_py_Queue___repr___code) →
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
    (∀ ctx, om.getAttr ctx (call3) "__name__" (rt4) = .ok a6 rt5) →
    (∀ sv, (a6) ≠ .str sv) →
    (∀ ctx, om.format ctx (a6) .null (rt5) = .ok fmt7 rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "id" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.format ctx (call11) (.str "#x") (rt12) = .ok fmt13 rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "_format" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ sv, (call18) ≠ .str sv) →
    (∀ ctx, om.format ctx (call18) .null (rt19) = .ok fmt20 rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.str (String.join (([Val.str "<", fmt7, Val.str " at ", fmt13, Val.str " ", fmt20, Val.str ">"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_queues_py_Queue___repr___wp : w17q_Lib_asyncio_queues_py_Queue___repr___spec := by
  unfold w17q_Lib_asyncio_queues_py_Queue___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_runners_py_Runner_close_code : Code :=
{
  name := "close"
  qualname := "Runner.close"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Shutdown and close event loop."]
  names := #["_state", "_State", "INITIALIZED", "_loop", "_cancel_all_tasks", "run_until_complete", "shutdown_asyncgens", "shutdown_default_executor", "constants", "THREAD_JOIN_TIMEOUT", "_set_event_loop", "events", "set_event_loop", "close", "CLOSED"]
  localsplusnames := #["self", "loop"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_CHECK, arg := 1 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[163, 65, 36, 67, 29, 0, 195, 29, 65, 22, 68, 51, 3]
}

def w17q_Lib_asyncio_runners_py_Runner_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 : Rt) (arg0 a2 g3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "INITIALIZED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 1) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt12 rt13 rt16 rt20 rt22 rt23 rt26 rt30 rt31 rt34 rt36 rt37 rt40 rt42 rt43 rt46 rt47 rt51 rt52 rt54 rt55 rt57 : Rt) (arg0 a2 g3 a6 a8 g9 call11 m14 self15 m17 self18 call19 call21 m24 self25 m27 self28 g29 a32 call33 call35 a38 g41 a44 call45 m48 self49 call50 g53 a56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "INITIALIZED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt5) = .ok a8 rt7) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_cancel_all_tasks" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [a8]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (a8) "run_until_complete" (rt12) = .ok (m14, self15) rt13) →
    (∀ ctx, om.getMethod ctx (a8) "shutdown_asyncgens" (rt13) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (m14) (rt20) = .ok none (rt20)) →
    (isFunction (m14) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [call19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (a8) "run_until_complete" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (a8) "shutdown_default_executor" (rt23) = .ok (m27, self28) rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "constants" r = .ok g29 { r with rt := rt30 }) →
    (∀ ctx, om.getAttr ctx (g29) "THREAD_JOIN_TIMEOUT" (rt30) = .ok a32 rt31) →
    (methodParts (m27) (rt31) = .ok none (rt31)) →
    (isFunction (m27) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a32]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (methodParts (m24) (rt34) = .ok none (rt34)) →
    (isFunction (m24) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call33]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_set_event_loop" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.isTrue ctx (a38) (rt37) = .ok true rt40) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt40 → loadGlobal e "events" r = .ok g41 { r with rt := rt42 }) →
    (∀ ctx, om.getAttr ctx (g41) "set_event_loop" (rt42) = .ok a44 rt43) →
    (methodParts (a44) (rt43) = .ok none (rt43)) →
    (isFunction (a44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (a44) (withSelf (.null) [.none]) [] (rt43) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (a8) "close" (rt46) = .ok (m48, self49) rt47) →
    (methodParts (m48) (rt47) = .ok none (rt47)) →
    (isFunction (m48) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) []) [] (rt47) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt51) = .ok () rt52) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt52 → loadGlobal e "_State" r = .ok g53 { r with rt := rt54 }) →
    (∀ ctx, om.getAttr ctx (g53) "CLOSED" (rt54) = .ok a56 rt55) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a56) (rt55) = .ok () rt57) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt12 rt13 rt16 rt20 rt22 rt23 rt26 rt30 rt31 rt34 rt36 rt37 rt40 rt41 rt45 rt46 rt48 rt49 rt51 : Rt) (arg0 a2 g3 a6 a8 g9 call11 m14 self15 m17 self18 call19 call21 m24 self25 m27 self28 g29 a32 call33 call35 a38 m42 self43 call44 g47 a50 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "INITIALIZED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt5) = .ok a8 rt7) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_cancel_all_tasks" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [a8]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (a8) "run_until_complete" (rt12) = .ok (m14, self15) rt13) →
    (∀ ctx, om.getMethod ctx (a8) "shutdown_asyncgens" (rt13) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (m14) (rt20) = .ok none (rt20)) →
    (isFunction (m14) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [call19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (a8) "run_until_complete" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (a8) "shutdown_default_executor" (rt23) = .ok (m27, self28) rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "constants" r = .ok g29 { r with rt := rt30 }) →
    (∀ ctx, om.getAttr ctx (g29) "THREAD_JOIN_TIMEOUT" (rt30) = .ok a32 rt31) →
    (methodParts (m27) (rt31) = .ok none (rt31)) →
    (isFunction (m27) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a32]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (methodParts (m24) (rt34) = .ok none (rt34)) →
    (isFunction (m24) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call33]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_set_event_loop" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.isTrue ctx (a38) (rt37) = .ok false rt40) →
    (∀ ctx, om.getMethod ctx (a8) "close" (rt40) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) []) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt45) = .ok () rt46) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "_State" r = .ok g47 { r with rt := rt48 }) →
    (∀ ctx, om.getAttr ctx (g47) "CLOSED" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a50) (rt49) = .ok () rt51) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_runners_py_Runner_close_wp : w17q_Lib_asyncio_runners_py_Runner_close_spec := by
  unfold w17q_Lib_asyncio_runners_py_Runner_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_runners_py_Runner__lazy_init_code : Code :=
{
  name := "_lazy_init"
  qualname := "Runner._lazy_init"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Runner is closed"]
  names := #["_state", "_State", "CLOSED", "RuntimeError", "INITIALIZED", "_loop_factory", "events", "new_event_loop", "_loop", "_set_event_loop", "set_event_loop", "_debug", "set_debug", "contextvars", "copy_context", "_context"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 85 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 21 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_runners_py_Runner__lazy_init_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt12 : Rt) (arg0 a2 g3 a6 g7 call9 ev11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "RuntimeError" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [.str "Runner is closed"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 42 } (ev11) (rt12))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 : Rt) (arg0 a2 g3 a6 a8 g9 a12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt5) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_State" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "INITIALIZED" (rt10) = .ok a12 rt11) →
    (((((if pyIs (rt11) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 rt13 rt15 rt19 rt20 rt21 rt24 rt25 rt28 rt29 rt31 rt32 rt34 : Rt) (arg0 a2 g3 a6 a8 g9 a12 a14 m16 self17 call18 a22 g23 a26 call27 g30 a33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt5) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_State" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "INITIALIZED" (rt10) = .ok a12 rt11) →
    (((((if pyIs (rt11) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop_factory" (rt11) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_loop_factory" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call18) (rt19) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt20) = .ok a22 rt21) →
    (a22 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "contextvars" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "copy_context" (rt24) = .ok a26 rt25) →
    (methodParts (a26) (rt25) = .ok none (rt25)) →
    (isFunction (a26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) []) [] (rt25) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call27) (rt28) = .ok () rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "_State" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getAttr ctx (g30) "INITIALIZED" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a33) (rt32) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 rt13 rt15 rt19 rt20 rt21 rt23 rt25 rt28 rt31 rt33 rt34 rt37 rt38 rt40 rt41 rt43 : Rt) (arg0 a2 g3 a6 a8 g9 a12 a14 m16 self17 call18 a22 a24 m26 self27 a29 call30 g32 a35 call36 g39 a42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt5) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_State" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "INITIALIZED" (rt10) = .ok a12 rt11) →
    (((((if pyIs (rt11) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop_factory" (rt11) = .ok a14 rt13) →
    (a14 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_loop_factory" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call18) (rt19) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt20) = .ok a22 rt21) →
    (a22 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "set_debug" (rt23) = .ok (m26, self27) rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt25) = .ok a29 rt28) →
    (methodParts (m26) (rt28) = .ok none (rt28)) →
    (isFunction (m26) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [a29]) [] (rt28) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "contextvars" r = .ok g32 { r with rt := rt33 }) →
    (∀ ctx, om.getAttr ctx (g32) "copy_context" (rt33) = .ok a35 rt34) →
    (methodParts (a35) (rt34) = .ok none (rt34)) →
    (isFunction (a35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (a35) (withSelf (.null) []) [] (rt34) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call36) (rt37) = .ok () rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_State" r = .ok g39 { r with rt := rt40 }) →
    (∀ ctx, om.getAttr ctx (g39) "INITIALIZED" (rt40) = .ok a42 rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a42) (rt41) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 rt13 rt16 rt17 rt20 rt21 rt22 rt25 rt26 rt29 rt30 rt33 rt34 rt36 rt37 rt39 : Rt) (arg0 a2 g3 a6 a8 g9 a12 a14 g15 a18 call19 a23 a27 g28 a31 call32 g35 a38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt5) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_State" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "INITIALIZED" (rt10) = .ok a12 rt11) →
    (((((if pyIs (rt11) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop_factory" (rt11) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "events" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "new_event_loop" (rt16) = .ok a18 rt17) →
    (methodParts (a18) (rt17) = .ok none (rt17)) →
    (isFunction (a18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) []) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_set_event_loop" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt25) = .ok a27 rt26) →
    (a27 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "contextvars" r = .ok g28 { r with rt := rt29 }) →
    (∀ ctx, om.getAttr ctx (g28) "copy_context" (rt29) = .ok a31 rt30) →
    (methodParts (a31) (rt30) = .ok none (rt30)) →
    (isFunction (a31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (a31) (withSelf (.null) []) [] (rt30) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call32) (rt33) = .ok () rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "_State" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (g35) "INITIALIZED" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a38) (rt37) = .ok () rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 rt13 rt16 rt17 rt20 rt21 rt22 rt25 rt26 rt28 rt30 rt33 rt36 rt38 rt39 rt42 rt43 rt45 rt46 rt48 : Rt) (arg0 a2 g3 a6 a8 g9 a12 a14 g15 a18 call19 a23 a27 a29 m31 self32 a34 call35 g37 a40 call41 g44 a47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt5) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_State" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "INITIALIZED" (rt10) = .ok a12 rt11) →
    (((((if pyIs (rt11) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop_factory" (rt11) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "events" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "new_event_loop" (rt16) = .ok a18 rt17) →
    (methodParts (a18) (rt17) = .ok none (rt17)) →
    (isFunction (a18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) []) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_set_event_loop" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt25) = .ok a27 rt26) →
    (a27 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt26) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "set_debug" (rt28) = .ok (m31, self32) rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt30) = .ok a34 rt33) →
    (methodParts (m31) (rt33) = .ok none (rt33)) →
    (isFunction (m31) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [a34]) [] (rt33) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "contextvars" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.getAttr ctx (g37) "copy_context" (rt38) = .ok a40 rt39) →
    (methodParts (a40) (rt39) = .ok none (rt39)) →
    (isFunction (a40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (a40) (withSelf (.null) []) [] (rt39) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call41) (rt42) = .ok () rt43) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "_State" r = .ok g44 { r with rt := rt45 }) →
    (∀ ctx, om.getAttr ctx (g44) "INITIALIZED" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a47) (rt46) = .ok () rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 rt13 rt16 rt17 rt20 rt21 rt22 rt25 rt27 rt28 rt30 rt33 rt34 rt35 rt38 rt39 rt42 rt43 rt45 rt46 rt48 : Rt) (arg0 a2 g3 a6 a8 g9 a12 a14 g15 a18 call19 a23 g26 a29 a31 call32 a36 g37 a40 call41 g44 a47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt5) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_State" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "INITIALIZED" (rt10) = .ok a12 rt11) →
    (((((if pyIs (rt11) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop_factory" (rt11) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "events" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "new_event_loop" (rt16) = .ok a18 rt17) →
    (methodParts (a18) (rt17) = .ok none (rt17)) →
    (isFunction (a18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) []) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_set_event_loop" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "events" r = .ok g26 { r with rt := rt27 }) →
    (∀ ctx, om.getAttr ctx (g26) "set_event_loop" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt28) = .ok a31 rt30) →
    (methodParts (a29) (rt30) = .ok none (rt30)) →
    (isFunction (a29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (a29) (withSelf (.null) [a31]) [] (rt30) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_set_event_loop" (.bool true) (rt33) = .ok () rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt34) = .ok a36 rt35) →
    (a36 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "contextvars" r = .ok g37 { r with rt := rt38 }) →
    (∀ ctx, om.getAttr ctx (g37) "copy_context" (rt38) = .ok a40 rt39) →
    (methodParts (a40) (rt39) = .ok none (rt39)) →
    (isFunction (a40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (a40) (withSelf (.null) []) [] (rt39) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call41) (rt42) = .ok () rt43) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "_State" r = .ok g44 { r with rt := rt45 }) →
    (∀ ctx, om.getAttr ctx (g44) "INITIALIZED" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a47) (rt46) = .ok () rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 55) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt11 rt13 rt16 rt17 rt20 rt21 rt22 rt25 rt27 rt28 rt30 rt33 rt34 rt35 rt37 rt39 rt42 rt45 rt47 rt48 rt51 rt52 rt54 rt55 rt57 : Rt) (arg0 a2 g3 a6 a8 g9 a12 a14 g15 a18 call19 a23 g26 a29 a31 call32 a36 a38 m40 self41 a43 call44 g46 a49 call50 g53 a56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_Runner__lazy_init_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_state" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_State" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "CLOSED" (rt4) = .ok a6 rt5) →
    (((((if pyIs (rt5) (a2) (a6) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_state" (rt5) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_State" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "INITIALIZED" (rt10) = .ok a12 rt11) →
    (((((if pyIs (rt11) (a8) (a12) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop_factory" (rt11) = .ok a14 rt13) →
    (a14 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "events" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "new_event_loop" (rt16) = .ok a18 rt17) →
    (methodParts (a18) (rt17) = .ok none (rt17)) →
    (isFunction (a18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a18) (withSelf (.null) []) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_set_event_loop" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "events" r = .ok g26 { r with rt := rt27 }) →
    (∀ ctx, om.getAttr ctx (g26) "set_event_loop" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt28) = .ok a31 rt30) →
    (methodParts (a29) (rt30) = .ok none (rt30)) →
    (isFunction (a29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (a29) (withSelf (.null) [a31]) [] (rt30) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_set_event_loop" (.bool true) (rt33) = .ok () rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt34) = .ok a36 rt35) →
    (a36 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_loop" (rt35) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "set_debug" (rt37) = .ok (m40, self41) rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "_debug" (rt39) = .ok a43 rt42) →
    (methodParts (m40) (rt42) = .ok none (rt42)) →
    (isFunction (m40) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [a43]) [] (rt42) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "contextvars" r = .ok g46 { r with rt := rt47 }) →
    (∀ ctx, om.getAttr ctx (g46) "copy_context" (rt47) = .ok a49 rt48) →
    (methodParts (a49) (rt48) = .ok none (rt48)) →
    (isFunction (a49) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (a49) (withSelf (.null) []) [] (rt48) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (call50) (rt51) = .ok () rt52) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt52 → loadGlobal e "_State" r = .ok g53 { r with rt := rt54 }) →
    (∀ ctx, om.getAttr ctx (g53) "INITIALIZED" (rt54) = .ok a56 rt55) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (a56) (rt55) = .ok () rt57) →
    ∀ fuel : Nat, evalFrame P om (fuel + 63) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_runners_py_Runner__lazy_init_wp : w17q_Lib_asyncio_runners_py_Runner__lazy_init_spec := by
  unfold w17q_Lib_asyncio_runners_py_Runner__lazy_init_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_runners_py_run_code (k_2 : Val) : Code :=
{
  name := "run"
  qualname := "run"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 2
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Execute the coroutine and return the result.\n\nThis function runs the passed coroutine, taking care of\nmanaging the asyncio event loop, finalizing asynchronous\ngenerators and closing the default executor.\n\nThis function cannot be called when another asyncio event loop is\nrunning in the same thread.\n\nIf debug is True, the event loop will be run in debug mode.\nIf loop_factory is passed, it is used for new event loop creation.\n\nThis function always creates a new event loop and closes it at the end.\nIt should be used as a main entry point for asyncio programs, and should\nideally only be called once.\n\nThe executor is given a timeout duration of 5 minutes to shutdown.\nIf the executor hasn't finished within that duration, a warning is\nemitted and the executor is closed.\n\nExample:\n\n    async def main():\n        await asyncio.sleep(1)\n        print('hello')\n\n    asyncio.run(main())\n", .str "asyncio.run() cannot be called from a running event loop", k_2]
  names := #["events", "_get_running_loop", "RuntimeError", "Runner", "run"]
  localsplusnames := #["main", "debug", "loop_factory", "runner"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[184, 17, 65, 20, 5, 193, 20, 11, 65, 37, 9]
}

def w17q_Lib_asyncio_runners_py_run_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_run_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt14 rt17 rt19 rt20 rt24 rt26 : Rt) (k_2 g1 a4 call5 g7 arg1 arg2 callkw10 sm12 sself13 sm15 sself16 call18 m21 self22 arg0 call23 call25 : Val) (kw9 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_run_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (call5 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "Runner" r = .ok g7 { r with rt := rt8 }) →
    (kwNames (k_2) (rt8) = .ok kw9 (rt8)) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, arg2]) kw9 (rt8) = .ok callkw10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.lookupSpecial ctx (callkw10) (specialName 1) (rt11) = .ok (some (sm12, sself13)) rt14) →
    (∀ ctx, om.lookupSpecial ctx (callkw10) (specialName 0) (rt14) = .ok (some (sm15, sself16)) rt17) →
    (methodParts (sm15) (rt17) = .ok none (rt17)) →
    (isFunction (sm15) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (sm15) (withSelf (sself16) []) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call18) "run" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [arg0]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (sm12) (rt24) = .ok none (rt24)) →
    (isFunction (sm12) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (sm12) (withSelf (sself13) [.none, .none, .none]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (call23) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt12 : Rt) (k_2 g1 a4 call5 g7 call9 ev11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py_run_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "events" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_get_running_loop" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (call5 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "RuntimeError" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [.str "asyncio.run() cannot be called from a running event loop"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 35 } (ev11) (rt12)))

theorem w17q_Lib_asyncio_runners_py_run_wp : w17q_Lib_asyncio_runners_py_run_spec := by
  unfold w17q_Lib_asyncio_runners_py_run_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_runners_py__cancel_all_tasks_code : Code :=
{
  name := "_cancel_all_tasks"
  qualname := "_cancel_all_tasks"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.none, .str "return_exceptions", .str "message", .str "unhandled exception during asyncio.run() shutdown", .str "exception", .str "task"]
  names := #["tasks", "all_tasks", "cancel", "run_until_complete", "gather", "cancelled", "exception", "call_exception_handler"]
  localsplusnames := #["loop", "to_cancel", "task"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .BUILD_MAP, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 84 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_MAP, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 86 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_runners_py__cancel_all_tasks_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt12 rt13 rt17 rt18 rt21 rt22 rt24 rt26 rt29 rt30 : Rt) (g1 a4 arg0 call5 it9 idx10 m14 self15 g16 a19 mp20 callex23 call25 it27 idx28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt12) = .ok (m14, self15) rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "tasks" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "gather" (rt17) = .ok a19 rt18) →
    (mkDict (rt18) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    ((isExactTuple (call5) : RM Bool) (rt22) = .ok true (rt22)) →
    ((isFunction (a19) : RM Bool) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.callDict ctx (a19) (call5) (mp20) (rt22) = .ok callex23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m14) (rt24) = .ok none (rt24)) →
    (isFunction (m14) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [callex23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt26) = .ok [it27, idx28] rt29) →
    (∀ e, (virtualNext e (it27) (idx28) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 : Rt) (g1 a4 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt14 rt15 rt19 rt20 rt21 rt25 rt26 rt29 rt30 rt32 rt34 rt37 rt38 : Rt) (g1 a4 arg0 call5 it9 idx10 item12 idx13 m16 self17 call18 m22 self23 g24 a27 mp28 callex31 call33 it35 idx36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item12) "cancel" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt20) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "tasks" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (g24) "gather" (rt25) = .ok a27 rt26) →
    (mkDict (rt26) = .ok mp28 rt29) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp28) : RM Unit) (rt29) = .ok () rt30) →
    ((isExactTuple (call5) : RM Bool) (rt30) = .ok true (rt30)) →
    ((isFunction (a27) : RM Bool) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.callDict ctx (a27) (call5) (mp28) (rt30) = .ok callex31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (m22) (rt32) = .ok none (rt32)) →
    (isFunction (m22) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [callex31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt34) = .ok [it35, idx36] rt37) →
    (∀ e, (virtualNext e (it35) (idx36) : RM (Option (Val × Val))) (rt37) = .ok none rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt12 rt13 rt17 rt18 rt21 rt22 rt24 rt26 rt29 rt32 rt33 rt37 rt39 rt40 : Rt) (g1 a4 arg0 call5 it9 idx10 m14 self15 g16 a19 mp20 callex23 call25 it27 idx28 item30 idx31 m34 self35 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt12) = .ok (m14, self15) rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "tasks" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "gather" (rt17) = .ok a19 rt18) →
    (mkDict (rt18) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    ((isExactTuple (call5) : RM Bool) (rt22) = .ok true (rt22)) →
    ((isFunction (a19) : RM Bool) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.callDict ctx (a19) (call5) (mp20) (rt22) = .ok callex23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m14) (rt24) = .ok none (rt24)) →
    (isFunction (m14) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [callex23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt26) = .ok [it27, idx28] rt29) →
    (∀ e, (virtualNext e (it27) (idx28) : RM (Option (Val × Val))) (rt29) = .ok (some (item30, idx31)) rt32) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item30) "cancelled" (rt32) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) []) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call36) (rt37) = .ok true rt39) →
    ((rt39).pendingExc = .null) →
    (∀ e, (virtualNext e (it27) (idx31) : RM (Option (Val × Val))) (rt39) = .ok none rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt14 rt15 rt19 rt20 rt21 rt25 rt26 rt29 rt30 rt32 rt34 rt37 rt40 rt41 rt45 rt47 rt48 : Rt) (g1 a4 arg0 call5 it9 idx10 item12 idx13 m16 self17 call18 m22 self23 g24 a27 mp28 callex31 call33 it35 idx36 item38 idx39 m42 self43 call44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item12) "cancel" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt20) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "tasks" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (g24) "gather" (rt25) = .ok a27 rt26) →
    (mkDict (rt26) = .ok mp28 rt29) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp28) : RM Unit) (rt29) = .ok () rt30) →
    ((isExactTuple (call5) : RM Bool) (rt30) = .ok true (rt30)) →
    ((isFunction (a27) : RM Bool) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.callDict ctx (a27) (call5) (mp28) (rt30) = .ok callex31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (m22) (rt32) = .ok none (rt32)) →
    (isFunction (m22) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [callex31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt34) = .ok [it35, idx36] rt37) →
    (∀ e, (virtualNext e (it35) (idx36) : RM (Option (Val × Val))) (rt37) = .ok (some (item38, idx39)) rt40) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item38) "cancelled" (rt40) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) []) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call44) (rt45) = .ok true rt47) →
    ((rt47).pendingExc = .null) →
    (∀ e, (virtualNext e (it35) (idx39) : RM (Option (Val × Val))) (rt47) = .ok none rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt12 rt13 rt17 rt18 rt21 rt22 rt24 rt26 rt29 rt32 rt33 rt37 rt39 rt40 rt44 rt45 : Rt) (g1 a4 arg0 call5 it9 idx10 m14 self15 g16 a19 mp20 callex23 call25 it27 idx28 item30 idx31 m34 self35 call36 m41 self42 call43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt12) = .ok (m14, self15) rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "tasks" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "gather" (rt17) = .ok a19 rt18) →
    (mkDict (rt18) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    ((isExactTuple (call5) : RM Bool) (rt22) = .ok true (rt22)) →
    ((isFunction (a19) : RM Bool) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.callDict ctx (a19) (call5) (mp20) (rt22) = .ok callex23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m14) (rt24) = .ok none (rt24)) →
    (isFunction (m14) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [callex23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt26) = .ok [it27, idx28] rt29) →
    (∀ e, (virtualNext e (it27) (idx28) : RM (Option (Val × Val))) (rt29) = .ok (some (item30, idx31)) rt32) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item30) "cancelled" (rt32) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) []) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call36) (rt37) = .ok false rt39) →
    (∀ ctx, om.getMethod ctx (item30) "exception" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (call43 = .none) →
    ((rt44).pendingExc = .null) →
    (∀ e, (virtualNext e (it27) (idx31) : RM (Option (Val × Val))) (rt44) = .ok none rt45) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt12 rt13 rt17 rt18 rt21 rt22 rt24 rt26 rt29 rt32 rt33 rt37 rt39 rt40 rt44 rt45 rt48 rt52 rt54 rt55 rt57 rt58 : Rt) (g1 a4 arg0 call5 it9 idx10 m14 self15 g16 a19 mp20 callex23 call25 it27 idx28 item30 idx31 m34 self35 call36 m41 self42 call43 m46 self47 m49 self50 call51 mp53 call56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt12) = .ok (m14, self15) rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "tasks" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (g16) "gather" (rt17) = .ok a19 rt18) →
    (mkDict (rt18) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    ((isExactTuple (call5) : RM Bool) (rt22) = .ok true (rt22)) →
    ((isFunction (a19) : RM Bool) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.callDict ctx (a19) (call5) (mp20) (rt22) = .ok callex23 rt24) →
    (rt24.pendingExc = .null) →
    (methodParts (m14) (rt24) = .ok none (rt24)) →
    (isFunction (m14) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [callex23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt26) = .ok [it27, idx28] rt29) →
    (∀ e, (virtualNext e (it27) (idx28) : RM (Option (Val × Val))) (rt29) = .ok (some (item30, idx31)) rt32) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item30) "cancelled" (rt32) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) []) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call36) (rt37) = .ok false rt39) →
    (∀ ctx, om.getMethod ctx (item30) "exception" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (call43 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "call_exception_handler" (rt44) = .ok (m46, self47) rt45) →
    (∀ ctx, om.getMethod ctx (item30) "exception" (rt45) = .ok (m49, self50) rt48) →
    (methodParts (m49) (rt48) = .ok none (rt48)) →
    (isFunction (m49) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m49) (withSelf (self50) []) [] (rt48) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (mkDict (rt52) = .ok mp53 rt54) →
    (∀ e, (dictFromItems e ([(.str "message"), (.str "unhandled exception during asyncio.run() shutdown"), (.str "exception"), (call51), (.str "task"), (item30)]) (mp53) : RM Unit) (rt54) = .ok () rt55) →
    (methodParts (m46) (rt55) = .ok none (rt55)) →
    (isFunction (m46) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) [mp53]) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    ((rt57).pendingExc = .null) →
    (∀ e, (virtualNext e (it27) (idx31) : RM (Option (Val × Val))) (rt57) = .ok none rt58) →
    ∀ fuel : Nat, evalFrame P om (fuel + 58) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt14 rt15 rt19 rt20 rt21 rt25 rt26 rt29 rt30 rt32 rt34 rt37 rt40 rt41 rt45 rt47 rt48 rt52 rt53 : Rt) (g1 a4 arg0 call5 it9 idx10 item12 idx13 m16 self17 call18 m22 self23 g24 a27 mp28 callex31 call33 it35 idx36 item38 idx39 m42 self43 call44 m49 self50 call51 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item12) "cancel" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt20) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "tasks" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (g24) "gather" (rt25) = .ok a27 rt26) →
    (mkDict (rt26) = .ok mp28 rt29) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp28) : RM Unit) (rt29) = .ok () rt30) →
    ((isExactTuple (call5) : RM Bool) (rt30) = .ok true (rt30)) →
    ((isFunction (a27) : RM Bool) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.callDict ctx (a27) (call5) (mp28) (rt30) = .ok callex31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (m22) (rt32) = .ok none (rt32)) →
    (isFunction (m22) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [callex31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt34) = .ok [it35, idx36] rt37) →
    (∀ e, (virtualNext e (it35) (idx36) : RM (Option (Val × Val))) (rt37) = .ok (some (item38, idx39)) rt40) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item38) "cancelled" (rt40) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) []) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call44) (rt45) = .ok false rt47) →
    (∀ ctx, om.getMethod ctx (item38) "exception" (rt47) = .ok (m49, self50) rt48) →
    (methodParts (m49) (rt48) = .ok none (rt48)) →
    (isFunction (m49) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m49) (withSelf (self50) []) [] (rt48) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (call51 = .none) →
    ((rt52).pendingExc = .null) →
    (∀ e, (virtualNext e (it35) (idx39) : RM (Option (Val × Val))) (rt52) = .ok none rt53) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt11 rt14 rt15 rt19 rt20 rt21 rt25 rt26 rt29 rt30 rt32 rt34 rt37 rt40 rt41 rt45 rt47 rt48 rt52 rt53 rt56 rt60 rt62 rt63 rt65 rt66 : Rt) (g1 a4 arg0 call5 it9 idx10 item12 idx13 m16 self17 call18 m22 self23 g24 a27 mp28 callex31 call33 it35 idx36 item38 idx39 m42 self43 call44 m49 self50 call51 m54 self55 m57 self58 call59 mp61 call64 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_runners_py__cancel_all_tasks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tasks" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "all_tasks" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item12) "cancel" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "run_until_complete" (rt20) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "tasks" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (g24) "gather" (rt25) = .ok a27 rt26) →
    (mkDict (rt26) = .ok mp28 rt29) →
    (∀ e, (dictFromItems e ([(.str "return_exceptions"), (.bool true)]) (mp28) : RM Unit) (rt29) = .ok () rt30) →
    ((isExactTuple (call5) : RM Bool) (rt30) = .ok true (rt30)) →
    ((isFunction (a27) : RM Bool) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.callDict ctx (a27) (call5) (mp28) (rt30) = .ok callex31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (m22) (rt32) = .ok none (rt32)) →
    (isFunction (m22) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [callex31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt34) = .ok [it35, idx36] rt37) →
    (∀ e, (virtualNext e (it35) (idx36) : RM (Option (Val × Val))) (rt37) = .ok (some (item38, idx39)) rt40) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item38) "cancelled" (rt40) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) []) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call44) (rt45) = .ok false rt47) →
    (∀ ctx, om.getMethod ctx (item38) "exception" (rt47) = .ok (m49, self50) rt48) →
    (methodParts (m49) (rt48) = .ok none (rt48)) →
    (isFunction (m49) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m49) (withSelf (self50) []) [] (rt48) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (call51 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "call_exception_handler" (rt52) = .ok (m54, self55) rt53) →
    (∀ ctx, om.getMethod ctx (item38) "exception" (rt53) = .ok (m57, self58) rt56) →
    (methodParts (m57) (rt56) = .ok none (rt56)) →
    (isFunction (m57) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m57) (withSelf (self58) []) [] (rt56) = .ok call59 rt60) →
    (rt60.pendingExc = .null) →
    (mkDict (rt60) = .ok mp61 rt62) →
    (∀ e, (dictFromItems e ([(.str "message"), (.str "unhandled exception during asyncio.run() shutdown"), (.str "exception"), (call59), (.str "task"), (item38)]) (mp61) : RM Unit) (rt62) = .ok () rt63) →
    (methodParts (m54) (rt63) = .ok none (rt63)) →
    (isFunction (m54) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) [mp61]) [] (rt63) = .ok call64 rt65) →
    (rt65.pendingExc = .null) →
    ((rt65).pendingExc = .null) →
    (∀ e, (virtualNext e (it35) (idx39) : RM (Option (Val × Val))) (rt65) = .ok none rt66) →
    ∀ fuel : Nat, evalFrame P om (fuel + 65) f none rt = .ok (.none) { rt66 with pyRecursionRemaining := (rt66).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_runners_py__cancel_all_tasks_wp : w17q_Lib_asyncio_runners_py__cancel_all_tasks_spec := by
  unfold w17q_Lib_asyncio_runners_py__cancel_all_tasks_spec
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


def w17q_Lib_asyncio_selector_events_py__test_selector_event_code : Code :=
{
  name := "_test_selector_event"
  qualname := "_test_selector_event"
  flags := 3
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bool false]
  names := #["get_key", "bool", "events", "KeyError"]
  localsplusnames := #["selector", "fd", "event", "key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 17, 48, 0, 176, 11, 63, 3, 190, 1, 63, 3]
}

def w17q_Lib_asyncio_selector_events_py__test_selector_event_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt11 rt13 : Rt) (arg0 m2 self3 arg1 call4 g6 a9 arg2 res10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__test_selector_event_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "get_key" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "bool" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (call4) "events" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 1 (a9) (arg2) (rt8) = .ok res10 rt11) →
    (methodParts (g6) (rt11) = .ok none (rt11)) →
    (isFunction (g6) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [res10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__test_selector_event_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_key" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__test_selector_event_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_key" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__test_selector_event_wp : w17q_Lib_asyncio_selector_events_py__test_selector_event_spec := by
  unfold w17q_Lib_asyncio_selector_events_py__test_selector_event_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___code : Code :=
{
  name := "__init__"
  qualname := "BaseSelectorEventLoop.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 4
  consts := #[.none, .str "Using selector: %s"]
  names := #["super", "__init__", "selectors", "DefaultSelector", "logger", "debug", "__class__", "__name__", "_selector", "_make_self_pipe", "weakref", "WeakValueDictionary", "_transports"]
  localsplusnames := #["self", "selector", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___code) →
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
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt20 rt21 rt23 rt25 rt28 rt29 rt30 rt34 rt36 rt37 rt40 rt41 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 call11 arg1 g13 a16 call17 g19 a22 a24 a26 call27 m31 self32 call33 g35 a38 call39 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___code) →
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
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "selectors" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "DefaultSelector" (rt14) = .ok a16 rt15) →
    (methodParts (a16) (rt15) = .ok none (rt15)) →
    (isFunction (a16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) []) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "logger" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (g19) "debug" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (call17) "__class__" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.getAttr ctx (a24) "__name__" (rt23) = .ok a26 rt25) →
    (methodParts (a22) (rt25) = .ok none (rt25)) →
    (isFunction (a22) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a22) (withSelf (.null) [.str "Using selector: %s", a26]) [] (rt25) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_selector" (call17) (rt28) = .ok () rt29) →
    (∀ ctx, om.getMethod ctx (arg0) "_make_self_pipe" (rt29) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) []) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "weakref" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (g35) "WeakValueDictionary" (rt36) = .ok a38 rt37) →
    (methodParts (a38) (rt37) = .ok none (rt37)) →
    (isFunction (a38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (a38) (withSelf (.null) []) [] (rt37) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_transports" (call39) (rt40) = .ok () rt41) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt19 rt22 rt23 rt24 rt28 rt30 rt31 rt34 rt35 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 call11 arg1 g13 a16 a18 a20 call21 m25 self26 call27 g29 a32 call33 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___code) →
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
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "logger" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "debug" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (arg1) "__class__" (rt15) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (a18) "__name__" (rt17) = .ok a20 rt19) →
    (methodParts (a16) (rt19) = .ok none (rt19)) →
    (isFunction (a16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [.str "Using selector: %s", a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_selector" (arg1) (rt22) = .ok () rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "_make_self_pipe" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "weakref" r = .ok g29 { r with rt := rt30 }) →
    (∀ ctx, om.getAttr ctx (g29) "WeakValueDictionary" (rt30) = .ok a32 rt31) →
    (methodParts (a32) (rt31) = .ok none (rt31)) →
    (isFunction (a32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (a32) (withSelf (.null) []) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_transports" (call33) (rt34) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___wp : w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___spec := by
  unfold w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_code : Code :=
{
  name := "close"
  qualname := "BaseSelectorEventLoop.close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.str "Cannot close a running event loop"]
  names := #["is_running", "RuntimeError", "is_closed", "_close_self_pipe", "super", "close", "_selector"]
  localsplusnames := #["self", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 4 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt11 rt13 rt15 : Rt) (cf2 arg0 m4 self5 call6 g10 call12 ev14 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "RuntimeError" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [.str "Cannot close a running event loop"]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call12) (Val.null) (rt13) = .error (.exc ev14) rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev14)) (excFinalRt P { f with instrPtr := 35 } (ev14) (rt15))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt10 rt14 rt16 : Rt) (cf2 arg0 m4 self5 call6 m11 self12 call13 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "is_closed" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt10 rt14 rt16 rt17 rt21 rt23 rt25 rt27 rt29 rt31 rt32 : Rt) (cf2 arg0 m4 self5 call6 m11 self12 call13 m18 self19 call20 g22 dv24 sup26 sa28 call30 a33 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "is_closed" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "_close_self_pipe" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "super" r = .ok g22 { r with rt := rt23 }) →
    (cellGet (cf2) (rt23) = .ok dv24 rt25) →
    (dv24 ≠ .null) →
    (∀ ctx, om.call ctx (g22) (if (21 &&& 2 != 0) || (g22 == .cls "super") then [dv24, arg0] else []) [] (rt25) = .ok sup26 rt27) →
    (∀ ctx, om.getAttr ctx (sup26) "close" (rt27) = .ok sa28 rt29) →
    (methodParts (sa28) (rt29) = .ok none (rt29)) →
    (isFunction (sa28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (sa28) (withSelf (.null) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_selector" (rt31) = .ok a33 rt32) →
    (a33 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt7 rt9 rt10 rt14 rt16 rt17 rt21 rt23 rt25 rt27 rt29 rt31 rt32 rt34 rt36 rt40 rt41 : Rt) (cf2 arg0 m4 self5 call6 m11 self12 call13 m18 self19 call20 g22 dv24 sup26 sa28 call30 a33 a35 m37 self38 call39 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "is_running" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "is_closed" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "_close_self_pipe" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "super" r = .ok g22 { r with rt := rt23 }) →
    (cellGet (cf2) (rt23) = .ok dv24 rt25) →
    (dv24 ≠ .null) →
    (∀ ctx, om.call ctx (g22) (if (21 &&& 2 != 0) || (g22 == .cls "super") then [dv24, arg0] else []) [] (rt25) = .ok sup26 rt27) →
    (∀ ctx, om.getAttr ctx (sup26) "close" (rt27) = .ok sa28 rt29) →
    (methodParts (sa28) (rt29) = .ok none (rt29)) →
    (isFunction (sa28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (sa28) (withSelf (.null) []) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_selector" (rt31) = .ok a33 rt32) →
    (a33 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_selector" (rt32) = .ok a35 rt34) →
    (∀ ctx, om.getMethod ctx (a35) "close" (rt34) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) []) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_selector" (.none) (rt40) = .ok () rt41) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt41 with pyRecursionRemaining := (rt41).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_wp : w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_spec := by
  unfold w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code : Code :=
{
  name := "_read_from_self"
  qualname := "BaseSelectorEventLoop._read_from_self"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bool true, .int (4096)]
  names := #["_ssock", "recv", "_process_self_data", "InterruptedError", "BlockingIOError"]
  localsplusnames := #["self", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[132, 35, 60, 0, 169, 17, 60, 0, 188, 11, 65, 24, 3, 193, 10, 10, 65, 24, 3, 193, 23, 1, 65, 24, 3]
}

def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "recv" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.int (4096)]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt10 rt14 rt15 rt17 rt21 rt23 : Rt) (arg0 a2 m4 self5 call6 m11 self12 call13 a16 m18 self19 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "recv" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.int (4096)]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "_process_self_data" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [call6]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ((rt14).pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "recv" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [.int (4096)]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call20) (rt21) = .ok false rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt10 rt14 rt16 : Rt) (arg0 ev1 g3 a9 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)) → loadGlobal e "InterruptedError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ((setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)).pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "recv" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.int (4096)]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt12 : Rt) (arg0 ev1 g3 g8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)) → loadGlobal e "InterruptedError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "BlockingIOError" r = .ok g8 { r with rt := rt9 }) →
    (checkExceptTypeValid (g8) (rt9) = .ok () rt10) →
    (givenMatches (ev1) 8 (g8) (rt10) = .ok true rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt12)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt12 : Rt) (arg0 ev1 g3 g8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)) → loadGlobal e "InterruptedError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "BlockingIOError" r = .ok g8 { r with rt := rt9 }) →
    (checkExceptTypeValid (g8) (rt9) = .ok () rt10) →
    (givenMatches (ev1) 8 (g8) (rt10) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt12) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt12)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt10 rt14 rt16 rt17 rt21 rt22 rt24 rt28 rt30 : Rt) (arg0 ev1 g3 a9 m11 self12 call13 m18 self19 call20 a23 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)) → loadGlobal e "InterruptedError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ((setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)).pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "recv" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.int (4096)]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "_process_self_data" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [call13]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ((rt21).pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_ssock" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "recv" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [.int (4096)]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok false rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_wp : w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_spec := by
  unfold w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_code (k_3 : Val) : Code :=
{
  name := "_write_to_self"
  qualname := "BaseSelectorEventLoop._write_to_self"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .bytes [0], .str "Fail to write a null byte into the self-pipe socket", k_3]
  names := #["_csock", "send", "OSError", "_debug", "logger", "debug"]
  localsplusnames := #["self", "csock"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[149, 17, 40, 0, 168, 53, 65, 36, 3, 193, 35, 1, 65, 36, 3]
}

def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_csock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_3 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_csock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (k_3 arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_csock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (a2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (a2) "send" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.bytes [0]]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_wp : w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_spec := by
  unfold w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code : Code :=
{
  name := "_ensure_fd_no_transport"
  qualname := "BaseSelectorEventLoop._ensure_fd_no_transport"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Invalid file object: ", .str "File descriptor ", .str " is used by transport "]
  names := #["isinstance", "int", "fileno", "AttributeError", "TypeError", "ValueError", "_transports", "get", "is_closing", "RuntimeError"]
  localsplusnames := #["self", "fd", "fileno", "transport"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RAISE_VARARGS, arg := 2 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[155, 25, 66, 4, 0, 194, 4, 39, 66, 43, 3]
}

def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 : Rt) (arg1 g1 g3 call5 arg0 a10 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_transports" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok false rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 rt24 rt26 : Rt) (arg1 g1 g3 call5 g9 m12 self13 call14 call16 arg0 a19 m21 self22 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "int" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getMethod ctx (arg1) "fileno" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g9) (rt15) = .ok none (rt15)) →
    (isFunction (g9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_transports" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "get" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [call16]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok false rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt18 rt22 rt24 : Rt) (arg1 g1 g3 call5 arg0 a10 m12 self13 call14 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_transports" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok true rt17) →
    (∀ ctx, om.getMethod ctx (call14) "is_closing" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok true rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt18 rt22 rt24 rt26 rt28 rt30 rt32 rt34 : Rt) (arg1 g1 g3 call5 arg0 a10 m12 self13 call14 m19 self20 call21 g25 call31 ev33 : Val) (cv27 cv29 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_transports" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok true rt17) →
    (∀ ctx, om.getMethod ctx (call14) "is_closing" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "RuntimeError" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.repr ctx (arg1) (rt26) = .ok (.str cv27) rt28) →
    (∀ ctx, om.repr ctx (call14) (rt28) = .ok (.str cv29) rt30) →
    (methodParts (g25) (rt30) = .ok none (rt30)) →
    (isFunction (g25) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [.str (String.join (([Val.str "File descriptor ", Val.str cv27, Val.str " is used by transport ", Val.str cv29] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call31) (Val.null) (rt32) = .error (.exc ev33) rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .error (.exc (ev33)) (excFinalRt P { f with instrPtr := 127 } (ev33) (rt34))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 rt24 rt26 rt27 rt31 rt33 : Rt) (arg1 g1 g3 call5 g9 m12 self13 call14 call16 arg0 a19 m21 self22 call23 m28 self29 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "int" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getMethod ctx (arg1) "fileno" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g9) (rt15) = .ok none (rt15)) →
    (isFunction (g9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_transports" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "get" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [call16]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    (∀ ctx, om.getMethod ctx (call23) "is_closing" (rt26) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt31) = .ok true rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 rt24 rt26 rt27 rt31 rt33 rt35 rt37 rt39 rt41 rt43 : Rt) (arg1 g1 g3 call5 g9 m12 self13 call14 call16 arg0 a19 m21 self22 call23 m28 self29 call30 g34 call40 ev42 : Val) (cv36 cv38 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "int" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getMethod ctx (arg1) "fileno" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g9) (rt15) = .ok none (rt15)) →
    (isFunction (g9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_transports" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "get" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [call16]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    (∀ ctx, om.getMethod ctx (call23) "is_closing" (rt26) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call30) (rt31) = .ok false rt33) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "RuntimeError" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.repr ctx (arg1) (rt35) = .ok (.str cv36) rt37) →
    (∀ ctx, om.repr ctx (call23) (rt37) = .ok (.str cv38) rt39) →
    (methodParts (g34) (rt39) = .ok none (rt39)) →
    (isFunction (g34) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [.str (String.join (([Val.str "File descriptor ", Val.str cv36, Val.str " is used by transport ", Val.str cv38] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt39) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call40) (Val.null) (rt41) = .error (.exc ev42) rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .error (.exc (ev42)) (excFinalRt P { f with instrPtr := 127 } (ev42) (rt43)))

theorem w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_wp : w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_spec := by
  unfold w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_code (k_1 : Val) : Code :=
{
  name := "_sock_accept"
  qualname := "BaseSelectorEventLoop._sock_accept"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.none, k_1]
  names := #["done", "fileno", "accept", "setblocking", "set_result", "BlockingIOError", "InterruptedError", "_ensure_fd_no_transport", "_add_reader", "_sock_accept", "add_done_callback", "functools", "partial", "_sock_read_done", "SystemExit", "KeyboardInterrupt", "BaseException", "set_exception"]
  localsplusnames := #["self", "fut", "sock", "fd", "conn", "address", "handle", "exc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 99 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 48 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 18 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 54 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 7 }, { op := .DELETE_FAST, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 7 }, { op := .DELETE_FAST, arg := 7 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[171, 35, 65, 34, 0, 193, 34, 65, 47, 68, 11, 3, 195, 20, 27, 68, 11, 3, 195, 47, 17, 68, 6, 3, 196, 6, 5, 68, 11, 3]
}

def w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "done" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (k_1 arg1 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "done" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 rt13 rt17 rt20 rt21 rt25 rt26 rt30 : Rt) (k_1 arg1 m2 self3 call4 arg2 m9 self10 call11 m14 self15 call16 u18 u19 m22 self23 call24 m27 self28 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg1) "done" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (∀ ctx, om.getMethod ctx (arg2) "fileno" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg2) "accept" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) []) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call16) 2 none : RM (List Val)) (rt17) = .ok [u18, u19] rt20) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (u18) "setblocking" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [.bool false]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg1) "set_result" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) ({ rt26 with heap := (rt26).heap.push (.tuple ([u18, u19] : List Val).toArray) }) = .ok none ({ rt26 with heap := (rt26).heap.push (.tuple ([u18, u19] : List Val).toArray) })) →
    (isFunction (m27) ({ rt26 with heap := (rt26).heap.push (.tuple ([u18, u19] : List Val).toArray) }) = .ok false ({ rt26 with heap := (rt26).heap.push (.tuple ([u18, u19] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.ref (rt26).heap.size]) [] ({ rt26 with heap := (rt26).heap.push (.tuple ([u18, u19] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_wp : w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_spec := by
  unfold w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___code : Code :=
{
  name := "__init__"
  qualname := "_SelectorTransport.__init__"
  flags := 134217731
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 1
  stacksize := 4
  consts := #[.str "socket", .str "sockname", .str "peername"]
  names := #["super", "__init__", "trsock", "TransportSocket", "_extra", "getsockname", "OSError", "getpeername", "socket", "error", "_sock", "fileno", "_sock_fd", "_context", "_protocol_connected", "set_protocol", "_server", "collections", "deque", "_buffer", "_buffer_size", "_conn_lost", "_closing", "_paused", "_attach", "_transports"]
  localsplusnames := #["self", "loop", "sock", "protocol", "extra", "server", "context", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 65 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 96 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 49 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 4 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 255 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[182, 29, 68, 58, 0, 193, 37, 29, 69, 27, 0, 196, 58, 26, 69, 24, 3, 197, 23, 1, 69, 24, 3, 197, 27, 36, 70, 2, 3, 198, 1, 1, 70, 2, 3]
}

def w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___code) →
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
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt22 rt26 rt27 rt29 rt30 rt33 rt34 rt35 rt39 rt40 rt41 rt42 rt43 rt47 rt48 rt50 rt51 rt54 rt55 rt56 rt57 rt58 rt59 rt60 rt62 rt64 rt66 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg4 arg1 call11 g13 a16 arg2 call17 a20 m23 self24 call25 a28 a31 m36 self37 call38 arg6 m44 self45 arg3 call46 arg5 g49 a52 call53 a61 a63 a65 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___code) →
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
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg4, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "trsock" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "TransportSocket" (rt14) = .ok a16 rt15) →
    (methodParts (a16) (rt15) = .ok none (rt15)) →
    (isFunction (a16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [arg2]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setItem ctx (a20) (.str "socket") (call17) (rt19) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (arg2) "getsockname" (rt21) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setItem ctx (a28) (.str "sockname") (call25) (rt27) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.contains ctx (a31) (.str "peername") (rt30) = .ok true rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt33) = .ok () rt34) →
    (∀ ctx, om.getMethod ctx (arg2) "fileno" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock_fd" (call38) (rt39) = .ok () rt40) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (arg6) (rt40) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol_connected" (.bool false) (rt41) = .ok () rt42) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [arg3]) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg5) (rt47) = .ok () rt48) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "collections" r = .ok g49 { r with rt := rt50 }) →
    (∀ ctx, om.getAttr ctx (g49) "deque" (rt50) = .ok a52 rt51) →
    (methodParts (a52) (rt51) = .ok none (rt51)) →
    (isFunction (a52) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (a52) (withSelf (.null) []) [] (rt51) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (call53) (rt54) = .ok () rt55) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) (rt55) = .ok () rt56) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt56) = .ok () rt57) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt57) = .ok () rt58) →
    (∀ ctx, om.setAttr ctx (arg0) "_paused" (.bool false) (rt58) = .ok () rt59) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt59) = .ok a61 rt60) →
    (a61 = .none) →
    (∀ ctx, om.getAttr ctx (arg1) "_transports" (rt60) = .ok a63 rt62) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt62) = .ok a65 rt64) →
    (∀ ctx, om.setItem ctx (a63) (a65) (arg0) (rt64) = .ok () rt66) →
    ∀ fuel : Nat, evalFrame P om (fuel + 79) f none rt = .ok (.none) { rt66 with pyRecursionRemaining := (rt66).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt22 rt26 rt27 rt29 rt30 rt33 rt34 rt35 rt39 rt40 rt41 rt42 rt43 rt47 rt48 rt50 rt51 rt54 rt55 rt56 rt57 rt58 rt59 rt60 rt62 rt64 rt68 rt69 rt71 rt73 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg4 arg1 call11 g13 a16 arg2 call17 a20 m23 self24 call25 a28 a31 m36 self37 call38 arg6 m44 self45 arg3 call46 arg5 g49 a52 call53 a61 a63 m65 self66 call67 a70 a72 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___code) →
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
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg4, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "trsock" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "TransportSocket" (rt14) = .ok a16 rt15) →
    (methodParts (a16) (rt15) = .ok none (rt15)) →
    (isFunction (a16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [arg2]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setItem ctx (a20) (.str "socket") (call17) (rt19) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (arg2) "getsockname" (rt21) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setItem ctx (a28) (.str "sockname") (call25) (rt27) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.contains ctx (a31) (.str "peername") (rt30) = .ok true rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt33) = .ok () rt34) →
    (∀ ctx, om.getMethod ctx (arg2) "fileno" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock_fd" (call38) (rt39) = .ok () rt40) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (arg6) (rt40) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol_connected" (.bool false) (rt41) = .ok () rt42) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [arg3]) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg5) (rt47) = .ok () rt48) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "collections" r = .ok g49 { r with rt := rt50 }) →
    (∀ ctx, om.getAttr ctx (g49) "deque" (rt50) = .ok a52 rt51) →
    (methodParts (a52) (rt51) = .ok none (rt51)) →
    (isFunction (a52) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (a52) (withSelf (.null) []) [] (rt51) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (call53) (rt54) = .ok () rt55) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) (rt55) = .ok () rt56) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt56) = .ok () rt57) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt57) = .ok () rt58) →
    (∀ ctx, om.setAttr ctx (arg0) "_paused" (.bool false) (rt58) = .ok () rt59) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt59) = .ok a61 rt60) →
    (a61 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt60) = .ok a63 rt62) →
    (∀ ctx, om.getMethod ctx (a63) "_attach" (rt62) = .ok (m65, self66) rt64) →
    (methodParts (m65) (rt64) = .ok none (rt64)) →
    (isFunction (m65) (rt64) = .ok false (rt64)) →
    (∀ ctx, om.call ctx (m65) (withSelf (self66) [arg0]) [] (rt64) = .ok call67 rt68) →
    (rt68.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg1) "_transports" (rt68) = .ok a70 rt69) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt69) = .ok a72 rt71) →
    (∀ ctx, om.setItem ctx (a70) (a72) (arg0) (rt71) = .ok () rt73) →
    ∀ fuel : Nat, evalFrame P om (fuel + 86) f none rt = .ok (.none) { rt73 with pyRecursionRemaining := (rt73).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt22 rt26 rt27 rt29 rt30 rt33 rt34 rt38 rt39 rt41 rt42 rt43 rt47 rt48 rt49 rt50 rt51 rt55 rt56 rt58 rt59 rt62 rt63 rt64 rt65 rt66 rt67 rt68 rt70 rt72 rt74 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg4 arg1 call11 g13 a16 arg2 call17 a20 m23 self24 call25 a28 a31 m35 self36 call37 a40 m44 self45 call46 arg6 m52 self53 arg3 call54 arg5 g57 a60 call61 a69 a71 a73 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___code) →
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
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg4, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "trsock" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "TransportSocket" (rt14) = .ok a16 rt15) →
    (methodParts (a16) (rt15) = .ok none (rt15)) →
    (isFunction (a16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [arg2]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setItem ctx (a20) (.str "socket") (call17) (rt19) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (arg2) "getsockname" (rt21) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setItem ctx (a28) (.str "sockname") (call25) (rt27) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.contains ctx (a31) (.str "peername") (rt30) = .ok false rt33) →
    (∀ ctx, om.getMethod ctx (arg2) "getpeername" (rt33) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) []) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.setItem ctx (a40) (.str "peername") (call37) (rt39) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt41) = .ok () rt42) →
    (∀ ctx, om.getMethod ctx (arg2) "fileno" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) []) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock_fd" (call46) (rt47) = .ok () rt48) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (arg6) (rt48) = .ok () rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol_connected" (.bool false) (rt49) = .ok () rt50) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt50) = .ok (m52, self53) rt51) →
    (methodParts (m52) (rt51) = .ok none (rt51)) →
    (isFunction (m52) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) [arg3]) [] (rt51) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg5) (rt55) = .ok () rt56) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt56 → loadGlobal e "collections" r = .ok g57 { r with rt := rt58 }) →
    (∀ ctx, om.getAttr ctx (g57) "deque" (rt58) = .ok a60 rt59) →
    (methodParts (a60) (rt59) = .ok none (rt59)) →
    (isFunction (a60) (rt59) = .ok false (rt59)) →
    (∀ ctx, om.call ctx (a60) (withSelf (.null) []) [] (rt59) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (call61) (rt62) = .ok () rt63) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) (rt63) = .ok () rt64) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt64) = .ok () rt65) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt65) = .ok () rt66) →
    (∀ ctx, om.setAttr ctx (arg0) "_paused" (.bool false) (rt66) = .ok () rt67) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt67) = .ok a69 rt68) →
    (a69 = .none) →
    (∀ ctx, om.getAttr ctx (arg1) "_transports" (rt68) = .ok a71 rt70) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt70) = .ok a73 rt72) →
    (∀ ctx, om.setItem ctx (a71) (a73) (arg0) (rt72) = .ok () rt74) →
    ∀ fuel : Nat, evalFrame P om (fuel + 88) f none rt = .ok (.none) { rt74 with pyRecursionRemaining := (rt74).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt22 rt26 rt27 rt29 rt30 rt33 rt34 rt38 rt39 rt41 rt42 rt43 rt47 rt48 rt49 rt50 rt51 rt55 rt56 rt58 rt59 rt62 rt63 rt64 rt65 rt66 rt67 rt68 rt70 rt72 rt76 rt77 rt79 rt81 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg4 arg1 call11 g13 a16 arg2 call17 a20 m23 self24 call25 a28 a31 m35 self36 call37 a40 m44 self45 call46 arg6 m52 self53 arg3 call54 arg5 g57 a60 call61 a69 a71 m73 self74 call75 a78 a80 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___code) →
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
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg4, arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "trsock" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "TransportSocket" (rt14) = .ok a16 rt15) →
    (methodParts (a16) (rt15) = .ok none (rt15)) →
    (isFunction (a16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [arg2]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setItem ctx (a20) (.str "socket") (call17) (rt19) = .ok () rt21) →
    (∀ ctx, om.getMethod ctx (arg2) "getsockname" (rt21) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setItem ctx (a28) (.str "sockname") (call25) (rt27) = .ok () rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.contains ctx (a31) (.str "peername") (rt30) = .ok false rt33) →
    (∀ ctx, om.getMethod ctx (arg2) "getpeername" (rt33) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) []) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_extra" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.setItem ctx (a40) (.str "peername") (call37) (rt39) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (arg2) (rt41) = .ok () rt42) →
    (∀ ctx, om.getMethod ctx (arg2) "fileno" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) []) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock_fd" (call46) (rt47) = .ok () rt48) →
    (∀ ctx, om.setAttr ctx (arg0) "_context" (arg6) (rt48) = .ok () rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol_connected" (.bool false) (rt49) = .ok () rt50) →
    (∀ ctx, om.getMethod ctx (arg0) "set_protocol" (rt50) = .ok (m52, self53) rt51) →
    (methodParts (m52) (rt51) = .ok none (rt51)) →
    (isFunction (m52) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) [arg3]) [] (rt51) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (arg5) (rt55) = .ok () rt56) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt56 → loadGlobal e "collections" r = .ok g57 { r with rt := rt58 }) →
    (∀ ctx, om.getAttr ctx (g57) "deque" (rt58) = .ok a60 rt59) →
    (methodParts (a60) (rt59) = .ok none (rt59)) →
    (isFunction (a60) (rt59) = .ok false (rt59)) →
    (∀ ctx, om.call ctx (a60) (withSelf (.null) []) [] (rt59) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer" (call61) (rt62) = .ok () rt63) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) (rt63) = .ok () rt64) →
    (∀ ctx, om.setAttr ctx (arg0) "_conn_lost" (Val.int 0) (rt64) = .ok () rt65) →
    (∀ ctx, om.setAttr ctx (arg0) "_closing" (.bool false) (rt65) = .ok () rt66) →
    (∀ ctx, om.setAttr ctx (arg0) "_paused" (.bool false) (rt66) = .ok () rt67) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt67) = .ok a69 rt68) →
    (a69 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt68) = .ok a71 rt70) →
    (∀ ctx, om.getMethod ctx (a71) "_attach" (rt70) = .ok (m73, self74) rt72) →
    (methodParts (m73) (rt72) = .ok none (rt72)) →
    (isFunction (m73) (rt72) = .ok false (rt72)) →
    (∀ ctx, om.call ctx (m73) (withSelf (self74) [arg0]) [] (rt72) = .ok call75 rt76) →
    (rt76.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg1) "_transports" (rt76) = .ok a78 rt77) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt77) = .ok a80 rt79) →
    (∀ ctx, om.setItem ctx (a78) (a80) (arg0) (rt79) = .ok () rt81) →
    ∀ fuel : Nat, evalFrame P om (fuel + 95) f none rt = .ok (.none) { rt81 with pyRecursionRemaining := (rt81).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___wp : w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_code : Code :=
{
  name := "set_protocol"
  qualname := "_SelectorTransport.set_protocol"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.bool true]
  names := #["_protocol", "_protocol_connected"]
  localsplusnames := #["self", "protocol"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol_connected" (.bool true) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_wp : w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___code (k_2 : Val) : Code :=
{
  name := "__del__"
  qualname := "_SelectorTransport.__del__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .str "unclosed transport ", k_2]
  names := #["_sock", "ResourceWarning", "close", "_server", "_detach"]
  localsplusnames := #["self", "_warn"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 91 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___code k_2) →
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
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt9 rt10 rt12 rt16 rt17 : Rt) (k_2 arg0 a2 arg1 g5 callkw8 a11 m13 self14 call15 a18 : Val) (cv3 : String) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___code k_2) →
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
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt16) = .ok a18 rt17) →
    (a18 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt9 rt10 rt12 rt16 rt17 rt19 rt21 rt25 : Rt) (k_2 arg0 a2 arg1 g5 callkw8 a11 m13 self14 call15 a18 a20 m22 self23 call24 : Val) (cv3 : String) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___code k_2) →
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
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt16) = .ok a18 rt17) →
    (a18 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt17) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "_detach" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [arg0]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___wp : w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_code (k_1 : Val) : Code :=
{
  name := "_fatal_error"
  qualname := "_SelectorTransport._fatal_error"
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
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 45 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt14 rt17 rt18 rt20 rt21 rt25 : Rt) (k_1 g1 arg1 g3 call5 arg0 a10 m12 self13 arg2 a15 mp16 call19 m22 self23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_code k_1) →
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
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt20 rt24 rt25 rt29 : Rt) (k_1 g1 arg1 g3 call5 arg0 a10 m12 self13 call14 g18 a21 arg2 callkw23 m26 self27 call28 : Val) (kw22 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_code k_1) →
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
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt18 rt22 : Rt) (k_1 g1 arg1 g3 call5 arg0 a10 m12 self13 call14 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_code k_1) →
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
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_wp : w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code : Code :=
{
  name := "_call_connection_lost"
  qualname := "_SelectorTransport._call_connection_lost"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["_protocol_connected", "_protocol", "connection_lost", "_sock", "close", "_loop", "_server", "_detach"]
  localsplusnames := #["self", "exc", "server"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 45, 66, 11, 0, 194, 11, 65, 26, 67, 37, 3]
}

def w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt11 rt12 rt13 : Rt) (arg0 ev1 a4 m6 self7 call8 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol_connected" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "close" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (.none) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (.none) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt12) = .ok a14 rt13) →
    (2 < f.fast.size) →
    (a14 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt13) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt13)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt11 rt12 rt13 rt15 rt19 rt20 : Rt) (arg0 ev1 a4 m6 self7 call8 a14 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol_connected" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2))) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "close" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (.none) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (.none) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt12) = .ok a14 rt13) →
    (2 < f.fast.size) →
    (a14 ≠ .none) →
    (∀ ctx, om.getMethod ctx (a14) "_detach" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg0]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (.none) (rt19) = .ok () rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt20) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt20)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt14 rt18 rt19 rt20 rt21 rt22 : Rt) (arg0 a2 a6 m8 self9 arg1 call10 a13 m15 self16 call17 a23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol_connected" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "connection_lost" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "close" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (.none) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (.none) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt21) = .ok a23 rt22) →
    (2 < f.fast.size) →
    (a23 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt14 rt18 rt19 rt20 rt21 rt22 rt24 rt28 rt29 : Rt) (arg0 a2 a6 m8 self9 arg1 call10 a13 m15 self16 call17 a23 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol_connected" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "connection_lost" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "close" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (.none) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (.none) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt21) = .ok a23 rt22) →
    (2 < f.fast.size) →
    (a23 ≠ .none) →
    (∀ ctx, om.getMethod ctx (a23) "_detach" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg0]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (.none) (rt28) = .ok () rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt13 rt14 rt15 : Rt) (arg0 a2 a6 m8 self9 call10 a16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol_connected" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "close" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (.none) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (.none) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt13) = .ok () rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt14) = .ok a16 rt15) →
    (2 < f.fast.size) →
    (a16 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt12 rt13 rt14 rt15 rt17 rt21 rt22 : Rt) (arg0 a2 a6 m8 self9 call10 a16 m18 self19 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol_connected" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "close" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_sock" (.none) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (.none) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (.none) (rt13) = .ok () rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_server" (rt14) = .ok a16 rt15) →
    (2 < f.fast.size) →
    (a16 ≠ .none) →
    (∀ ctx, om.getMethod ctx (a16) "_detach" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [arg0]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_server" (.none) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_wp : w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___code : Code :=
{
  name := "__init__"
  qualname := "_SelectorSocketTransport.__init__"
  flags := 134217731
  argcount := 8
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 1
  stacksize := 8
  consts := #[.none]
  names := #["_read_ready_cb", "super", "__init__", "_eof", "_empty_waiter", "_HAS_SENDMSG", "_write_sendmsg", "_write_ready", "_write_send", "base_events", "_set_nodelay", "_sock", "_call_soon", "_protocol", "connection_made", "_add_reader", "_sock_fd", "_read_ready", "futures", "_set_result_unless_cancelled"]
  localsplusnames := #["self", "loop", "sock", "protocol", "waiter", "extra", "server", "context", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 53 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 103 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 arg0 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (8 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt15 rt17 rt19 rt20 rt22 rt24 rt25 rt27 rt30 rt31 rt34 rt36 rt39 rt40 rt43 rt45 rt47 rt50 : Rt) (cf2 arg0 g4 dv6 sup8 sa10 arg1 arg2 arg3 arg5 arg6 arg7 call12 g16 a21 g23 a26 a28 call29 m32 self33 a35 a37 call38 m41 self42 a44 a46 a48 call49 arg4 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (methodParts (sa10) (rt11) = .ok none (rt11)) →
    (isFunction (sa10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [arg1, arg2, arg3, arg5, arg6, arg7]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof" (.bool false) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt14) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_HAS_SENDMSG" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.isTrue ctx (g16) (rt17) = .ok true rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_sendmsg" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (a21) (rt20) = .ok () rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "base_events" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "_set_nodelay" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt25) = .ok a28 rt27) →
    (methodParts (a26) (rt27) = .ok none (rt27)) →
    (isFunction (a26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) [a28]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt31) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (a35) "connection_made" (rt34) = .ok a37 rt36) →
    (methodParts (m32) (rt36) = .ok none (rt36)) →
    (isFunction (m32) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [a37, arg0]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt39) = .ok (m41, self42) rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "_add_reader" (rt40) = .ok a44 rt43) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt43) = .ok a46 rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready" (rt45) = .ok a48 rt47) →
    (methodParts (m41) (rt47) = .ok none (rt47)) →
    (isFunction (m41) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [a44, a46, a48]) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (arg4 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt15 rt17 rt19 rt20 rt22 rt24 rt25 rt27 rt30 rt31 rt34 rt36 rt39 rt40 rt43 rt45 rt47 rt50 rt51 rt55 rt56 rt59 : Rt) (cf2 arg0 g4 dv6 sup8 sa10 arg1 arg2 arg3 arg5 arg6 arg7 call12 g16 a21 g23 a26 a28 call29 m32 self33 a35 a37 call38 m41 self42 a44 a46 a48 call49 arg4 m52 self53 g54 a57 call58 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (methodParts (sa10) (rt11) = .ok none (rt11)) →
    (isFunction (sa10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [arg1, arg2, arg3, arg5, arg6, arg7]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof" (.bool false) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt14) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_HAS_SENDMSG" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.isTrue ctx (g16) (rt17) = .ok true rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_sendmsg" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (a21) (rt20) = .ok () rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "base_events" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "_set_nodelay" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt25) = .ok a28 rt27) →
    (methodParts (a26) (rt27) = .ok none (rt27)) →
    (isFunction (a26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) [a28]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt31) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (a35) "connection_made" (rt34) = .ok a37 rt36) →
    (methodParts (m32) (rt36) = .ok none (rt36)) →
    (isFunction (m32) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [a37, arg0]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt39) = .ok (m41, self42) rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "_add_reader" (rt40) = .ok a44 rt43) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt43) = .ok a46 rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready" (rt45) = .ok a48 rt47) →
    (methodParts (m41) (rt47) = .ok none (rt47)) →
    (isFunction (m41) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [a44, a46, a48]) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (arg4 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt50) = .ok (m52, self53) rt51) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt51 → loadGlobal e "futures" r = .ok g54 { r with rt := rt55 }) →
    (∀ ctx, om.getAttr ctx (g54) "_set_result_unless_cancelled" (rt55) = .ok a57 rt56) →
    (methodParts (m52) (rt56) = .ok none (rt56)) →
    (isFunction (m52) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) [a57, arg4, .none]) [] (rt56) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 68) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt15 rt17 rt19 rt20 rt22 rt24 rt25 rt27 rt30 rt31 rt34 rt36 rt39 rt40 rt43 rt45 rt47 rt50 : Rt) (cf2 arg0 g4 dv6 sup8 sa10 arg1 arg2 arg3 arg5 arg6 arg7 call12 g16 a21 g23 a26 a28 call29 m32 self33 a35 a37 call38 m41 self42 a44 a46 a48 call49 arg4 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (methodParts (sa10) (rt11) = .ok none (rt11)) →
    (isFunction (sa10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [arg1, arg2, arg3, arg5, arg6, arg7]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof" (.bool false) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt14) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_HAS_SENDMSG" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.isTrue ctx (g16) (rt17) = .ok false rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_send" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (a21) (rt20) = .ok () rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "base_events" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "_set_nodelay" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt25) = .ok a28 rt27) →
    (methodParts (a26) (rt27) = .ok none (rt27)) →
    (isFunction (a26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) [a28]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt31) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (a35) "connection_made" (rt34) = .ok a37 rt36) →
    (methodParts (m32) (rt36) = .ok none (rt36)) →
    (isFunction (m32) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [a37, arg0]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt39) = .ok (m41, self42) rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "_add_reader" (rt40) = .ok a44 rt43) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt43) = .ok a46 rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready" (rt45) = .ok a48 rt47) →
    (methodParts (m41) (rt47) = .ok none (rt47)) →
    (isFunction (m41) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [a44, a46, a48]) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (arg4 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt15 rt17 rt19 rt20 rt22 rt24 rt25 rt27 rt30 rt31 rt34 rt36 rt39 rt40 rt43 rt45 rt47 rt50 rt51 rt55 rt56 rt59 : Rt) (cf2 arg0 g4 dv6 sup8 sa10 arg1 arg2 arg3 arg5 arg6 arg7 call12 g16 a21 g23 a26 a28 call29 m32 self33 a35 a37 call38 m41 self42 a44 a46 a48 call49 arg4 m52 self53 g54 a57 call58 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___code) →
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
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "super" r = .ok g4 { r with rt := rt5 }) →
    (cellGet (cf2) (rt5) = .ok dv6 rt7) →
    (dv6 ≠ .null) →
    (∀ ctx, om.call ctx (g4) (if (9 &&& 2 != 0) || (g4 == .cls "super") then [dv6, arg0] else []) [] (rt7) = .ok sup8 rt9) →
    (∀ ctx, om.getAttr ctx (sup8) "__init__" (rt9) = .ok sa10 rt11) →
    (methodParts (sa10) (rt11) = .ok none (rt11)) →
    (isFunction (sa10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (sa10) (withSelf (.null) [arg1, arg2, arg3, arg5, arg6, arg7]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_eof" (.bool false) (rt13) = .ok () rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "_empty_waiter" (.none) (rt14) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_HAS_SENDMSG" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.isTrue ctx (g16) (rt17) = .ok false rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_send" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (a21) (rt20) = .ok () rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "base_events" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "_set_nodelay" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" (rt25) = .ok a28 rt27) →
    (methodParts (a26) (rt27) = .ok none (rt27)) →
    (isFunction (a26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) [a28]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt31) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (a35) "connection_made" (rt34) = .ok a37 rt36) →
    (methodParts (m32) (rt36) = .ok none (rt36)) →
    (isFunction (m32) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [a37, arg0]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt39) = .ok (m41, self42) rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "_add_reader" (rt40) = .ok a44 rt43) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt43) = .ok a46 rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready" (rt45) = .ok a48 rt47) →
    (methodParts (m41) (rt47) = .ok none (rt47)) →
    (isFunction (m41) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [a44, a46, a48]) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (arg4 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt50) = .ok (m52, self53) rt51) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt51 → loadGlobal e "futures" r = .ok g54 { r with rt := rt55 }) →
    (∀ ctx, om.getAttr ctx (g54) "_set_result_unless_cancelled" (rt55) = .ok a57 rt56) →
    (methodParts (m52) (rt56) = .ok none (rt56)) →
    (isFunction (m52) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) [a57, arg4, .none]) [] (rt56) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 66) f none rt = .ok (.none) { rt59 with pyRecursionRemaining := (rt59).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___wp : w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_code : Code :=
{
  name := "set_protocol"
  qualname := "_SelectorSocketTransport.set_protocol"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 4
  consts := #[.none]
  names := #["isinstance", "protocols", "BufferedProtocol", "_read_ready__get_buffer", "_read_ready_cb", "_read_ready__data_received", "super", "set_protocol"]
  localsplusnames := #["self", "protocol", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt7 rt10 rt12 rt13 rt15 rt17 rt19 rt21 rt23 rt25 : Rt) (cf2 g3 arg1 g5 a8 call9 arg0 a14 g16 dv18 sup20 sa22 call24 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "protocols" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "BufferedProtocol" (rt6) = .ok a8 rt7) →
    (methodParts (g3) (rt7) = .ok none (rt7)) →
    (isFunction (g3) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1, a8]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready__get_buffer" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (a14) (rt13) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "super" r = .ok g16 { r with rt := rt17 }) →
    (cellGet (cf2) (rt17) = .ok dv18 rt19) →
    (dv18 ≠ .null) →
    (∀ ctx, om.call ctx (g16) (if (29 &&& 2 != 0) || (g16 == .cls "super") then [dv18, arg0] else []) [] (rt19) = .ok sup20 rt21) →
    (∀ ctx, om.getAttr ctx (sup20) "set_protocol" (rt21) = .ok sa22 rt23) →
    (methodParts (sa22) (rt23) = .ok none (rt23)) →
    (isFunction (sa22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (sa22) (withSelf (.null) [arg1]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt7 rt10 rt12 rt13 rt15 rt17 rt19 rt21 rt23 rt25 : Rt) (cf2 g3 arg1 g5 a8 call9 arg0 a14 g16 dv18 sup20 sa22 call24 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "protocols" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "BufferedProtocol" (rt6) = .ok a8 rt7) →
    (methodParts (g3) (rt7) = .ok none (rt7)) →
    (isFunction (g3) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1, a8]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready__data_received" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (a14) (rt13) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "super" r = .ok g16 { r with rt := rt17 }) →
    (cellGet (cf2) (rt17) = .ok dv18 rt19) →
    (dv18 ≠ .null) →
    (∀ ctx, om.call ctx (g16) (if (29 &&& 2 != 0) || (g16 == .cls "super") then [dv18, arg0] else []) [] (rt19) = .ok sup20 rt21) →
    (∀ ctx, om.getAttr ctx (sup20) "set_protocol" (rt21) = .ok sa22 rt23) →
    (methodParts (sa22) (rt23) = .ok none (rt23)) →
    (isFunction (sa22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (sa22) (withSelf (.null) [arg1]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_wp : w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code : Code :=
{
  name := "writelines"
  qualname := "_SelectorSocketTransport.writelines"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Cannot call writelines() after write_eof()", .str "unable to writelines; sendfile is in progress", .str "socket.send() raised exception."]
  names := #["_eof", "RuntimeError", "_empty_waiter", "_conn_lost", "constants", "LOG_THRESHOLD_FOR_CONNLOST_WRITES", "logger", "warning", "_buffer", "append", "memoryview", "_buffer_size", "len", "_write_ready", "_add_writer", "_sock_fd", "_maybe_pause_protocol"]
  localsplusnames := #["self", "list_of_data", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 83 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 85 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 : Rt) (arg0 a2 g5 call7 ev9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "RuntimeError" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.str "Cannot call writelines() after write_eof()"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call7) (Val.null) (rt8) = .error (.exc ev9) rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev9)) (excFinalRt P { f with instrPtr := 30 } (ev9) (rt10))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt12 : Rt) (arg0 a2 a6 g7 call9 ev11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "RuntimeError" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [.str "unable to writelines; sendfile is in progress"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call9) (Val.null) (rt10) = .error (.exc ev11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev11)) (excFinalRt P { f with instrPtr := 55 } (ev11) (rt12))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt16 rt17 rt20 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 a18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok none rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt16 rt17 rt20 rt21 rt25 rt26 rt29 rt30 rt33 rt35 rt38 rt39 rt43 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 a18 m22 self23 call24 a27 m31 self32 a34 a36 call37 m40 self41 call42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok none rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_ready" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) []) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.isTrue ctx (a27) (rt26) = .ok true rt29) →
    (∀ ctx, om.getMethod ctx (arg0) "_add_writer" (rt29) = .ok (m31, self32) rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt30) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_ready" (rt33) = .ok a36 rt35) →
    (methodParts (m31) (rt35) = .ok none (rt35)) →
    (isFunction (m31) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [a34, a36]) [] (rt35) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt38) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) []) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt16 rt17 rt20 rt21 rt25 rt26 rt29 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 a18 m22 self23 call24 a27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok none rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_ready" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) []) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.isTrue ctx (a27) (rt26) = .ok false rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt18 rt20 rt21 rt23 rt27 rt29 rt31 rt32 rt35 rt37 rt39 rt40 rt41 rt42 rt45 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 item16 idx17 a22 m24 self25 g26 call28 call30 a33 g34 call36 res38 a43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item16) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "append" (rt21) = .ok (m24, self25) rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "memoryview" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [item16]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (m24) (rt29) = .ok none (rt29)) →
    (isFunction (m24) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call28]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt31) = .ok a33 rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "len" r = .ok g34 { r with rt := rt35 }) →
    (methodParts (g34) (rt35) = .ok none (rt35)) →
    (isFunction (g34) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [item16]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 13 (a33) (call36) (rt37) = .ok res38 rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res38) (rt39) = .ok () rt40) →
    ((rt40).pendingExc = .null) →
    (∀ e, (virtualNext e (it13) (idx17) : RM (Option (Val × Val))) (rt40) = .ok none rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.isTrue ctx (a43) (rt42) = .ok false rt45) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (.none) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt18 rt20 rt21 rt22 rt25 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 item16 idx17 a23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item16) (rt18) = .ok false rt20) →
    ((rt20).pendingExc = .null) →
    (∀ e, (virtualNext e (it13) (idx17) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt18 rt20 rt21 rt23 rt27 rt29 rt31 rt32 rt35 rt37 rt39 rt40 rt41 rt42 rt45 rt46 rt50 rt51 rt54 rt55 rt58 rt60 rt63 rt64 rt68 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 item16 idx17 a22 m24 self25 g26 call28 call30 a33 g34 call36 res38 a43 m47 self48 call49 a52 m56 self57 a59 a61 call62 m65 self66 call67 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item16) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "append" (rt21) = .ok (m24, self25) rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "memoryview" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [item16]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (m24) (rt29) = .ok none (rt29)) →
    (isFunction (m24) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call28]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt31) = .ok a33 rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "len" r = .ok g34 { r with rt := rt35 }) →
    (methodParts (g34) (rt35) = .ok none (rt35)) →
    (isFunction (g34) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [item16]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 13 (a33) (call36) (rt37) = .ok res38 rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res38) (rt39) = .ok () rt40) →
    ((rt40).pendingExc = .null) →
    (∀ e, (virtualNext e (it13) (idx17) : RM (Option (Val × Val))) (rt40) = .ok none rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.isTrue ctx (a43) (rt42) = .ok true rt45) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_ready" (rt45) = .ok (m47, self48) rt46) →
    (methodParts (m47) (rt46) = .ok none (rt46)) →
    (isFunction (m47) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (m47) (withSelf (self48) []) [] (rt46) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.isTrue ctx (a52) (rt51) = .ok true rt54) →
    (∀ ctx, om.getMethod ctx (arg0) "_add_writer" (rt54) = .ok (m56, self57) rt55) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt55) = .ok a59 rt58) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_ready" (rt58) = .ok a61 rt60) →
    (methodParts (m56) (rt60) = .ok none (rt60)) →
    (isFunction (m56) (rt60) = .ok false (rt60)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) [a59, a61]) [] (rt60) = .ok call62 rt63) →
    (rt63.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt63) = .ok (m65, self66) rt64) →
    (methodParts (m65) (rt64) = .ok none (rt64)) →
    (isFunction (m65) (rt64) = .ok false (rt64)) →
    (∀ ctx, om.call ctx (m65) (withSelf (self66) []) [] (rt64) = .ok call67 rt68) →
    (rt68.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 70) f none rt = .ok (.none) { rt68 with pyRecursionRemaining := (rt68).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt18 rt20 rt21 rt23 rt27 rt29 rt31 rt32 rt35 rt37 rt39 rt40 rt41 rt42 rt45 rt46 rt50 rt51 rt54 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 item16 idx17 a22 m24 self25 g26 call28 call30 a33 g34 call36 res38 a43 m47 self48 call49 a52 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item16) (rt18) = .ok true rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "append" (rt21) = .ok (m24, self25) rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "memoryview" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [item16]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (m24) (rt29) = .ok none (rt29)) →
    (isFunction (m24) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call28]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer_size" (rt31) = .ok a33 rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "len" r = .ok g34 { r with rt := rt35 }) →
    (methodParts (g34) (rt35) = .ok none (rt35)) →
    (isFunction (g34) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [item16]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 13 (a33) (call36) (rt37) = .ok res38 rt39) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (res38) (rt39) = .ok () rt40) →
    ((rt40).pendingExc = .null) →
    (∀ e, (virtualNext e (it13) (idx17) : RM (Option (Val × Val))) (rt40) = .ok none rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.isTrue ctx (a43) (rt42) = .ok true rt45) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_ready" (rt45) = .ok (m47, self48) rt46) →
    (methodParts (m47) (rt46) = .ok none (rt46)) →
    (isFunction (m47) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (m47) (withSelf (self48) []) [] (rt46) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.isTrue ctx (a52) (rt51) = .ok false rt54) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt18 rt20 rt21 rt22 rt25 rt26 rt30 rt31 rt34 rt35 rt38 rt40 rt43 rt44 rt48 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 item16 idx17 a23 m27 self28 call29 a32 m36 self37 a39 a41 call42 m45 self46 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item16) (rt18) = .ok false rt20) →
    ((rt20).pendingExc = .null) →
    (∀ e, (virtualNext e (it13) (idx17) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_ready" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.isTrue ctx (a32) (rt31) = .ok true rt34) →
    (∀ ctx, om.getMethod ctx (arg0) "_add_writer" (rt34) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt35) = .ok a39 rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "_write_ready" (rt38) = .ok a41 rt40) →
    (methodParts (m36) (rt40) = .ok none (rt40)) →
    (isFunction (m36) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [a39, a41]) [] (rt40) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_maybe_pause_protocol" (rt43) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 rt18 rt20 rt21 rt22 rt25 rt26 rt30 rt31 rt34 : Rt) (arg0 a2 a6 arg1 a10 it13 idx14 item16 idx17 a23 m27 self28 call29 a32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_eof" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn_lost" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (item16) (rt18) = .ok false rt20) →
    ((rt20).pendingExc = .null) →
    (∀ e, (virtualNext e (it13) (idx17) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "_write_ready" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.isTrue ctx (a32) (rt31) = .ok false rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_wp : w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_spec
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


def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_code : Code :=
{
  name := "_call_connection_lost"
  qualname := "_SelectorSocketTransport._call_connection_lost"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 7
  consts := #[.none, .str "Connection is closed by peer"]
  names := #["super", "_call_connection_lost", "_write_ready", "_read_ready_cb", "_empty_waiter", "set_exception", "ConnectionError"]
  localsplusnames := #["self", "exc", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[132, 15, 65, 23, 0, 193, 23, 65, 3, 66, 26, 3]
}

def w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a16 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_code) →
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
    (∀ ctx, om.getAttr ctx (sup7) "_call_connection_lost" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (.none) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) (rt13) = .ok () rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt14) = .ok a16 rt15) →
    (a16 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 rt17 rt19 rt23 rt25 rt27 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg1 call11 a16 a18 m20 self21 g22 call24 call26 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_code) →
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
    (∀ ctx, om.getAttr ctx (sup7) "_call_connection_lost" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (.none) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) (rt13) = .ok () rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt14) = .ok a16 rt15) →
    (a16 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt15) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "set_exception" (rt17) = .ok (m20, self21) rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "ConnectionError" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [.str "Connection is closed by peer"]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (m20) (rt25) = .ok none (rt25)) →
    (isFunction (m20) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [call24]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt5 rt6 rt7 : Rt) (cf2 ev3 arg0 a8 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (.none) (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4))) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) (rt5) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt6) = .ok a8 rt7) →
    (a8 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev3)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt5 rt6 rt7 rt9 rt11 rt15 rt17 rt19 : Rt) (cf2 ev3 arg0 a8 a10 m12 self13 g14 call16 call18 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_write_ready" (.none) (setExcInfoVal (ev3) (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4))) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_read_ready_cb" (.none) (rt5) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt6) = .ok a8 rt7) →
    (a8 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_empty_waiter" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "set_exception" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "ConnectionError" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [.str "Connection is closed by peer"]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (m12) (rt17) = .ok none (rt17)) →
    (isFunction (m12) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .error (.exc (ev3)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4)))) (rt19) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev3) (rt4)))) (rt19)).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_wp : w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___code : Code :=
{
  name := "__init__"
  qualname := "_SelectorDatagramTransport.__init__"
  flags := 134217731
  argcount := 7
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 1
  stacksize := 6
  consts := #[.int (0)]
  names := #["super", "__init__", "_address", "_buffer_size", "_call_soon", "_protocol", "connection_made", "_add_reader", "_sock_fd", "_read_ready", "futures", "_set_result_unless_cancelled"]
  localsplusnames := #["self", "loop", "sock", "protocol", "address", "waiter", "extra", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 54 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NONE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___code) →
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
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 rt18 rt20 rt23 rt24 rt27 rt29 rt31 rt34 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg1 arg2 arg3 arg6 call11 arg4 m16 self17 a19 a21 call22 m25 self26 a28 a30 a32 call33 arg5 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___code) →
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
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1, arg2, arg3, arg6]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_address" (arg4) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) (rt13) = .ok () rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt15) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (a19) "connection_made" (rt18) = .ok a21 rt20) →
    (methodParts (m16) (rt20) = .ok none (rt20)) →
    (isFunction (m16) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [a21, arg0]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt23) = .ok (m25, self26) rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_add_reader" (rt24) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready" (rt29) = .ok a32 rt31) →
    (methodParts (m25) (rt31) = .ok none (rt31)) →
    (isFunction (m25) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [a28, a30, a32]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (arg5 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt14 rt15 rt18 rt20 rt23 rt24 rt27 rt29 rt31 rt34 rt35 rt39 rt40 rt43 : Rt) (cf2 g3 dv5 arg0 sup7 sa9 arg1 arg2 arg3 arg6 call11 arg4 m16 self17 a19 a21 call22 m25 self26 a28 a30 a32 call33 arg5 m36 self37 g38 a41 call42 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___code) →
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
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1, arg2, arg3, arg6]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_address" (arg4) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_buffer_size" (Val.int 0) (rt13) = .ok () rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "_protocol" (rt15) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (a19) "connection_made" (rt18) = .ok a21 rt20) →
    (methodParts (m16) (rt20) = .ok none (rt20)) →
    (isFunction (m16) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [a21, arg0]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt23) = .ok (m25, self26) rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_add_reader" (rt24) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_sock_fd" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_read_ready" (rt29) = .ok a32 rt31) →
    (methodParts (m25) (rt31) = .ok none (rt31)) →
    (isFunction (m25) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [a28, a30, a32]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (arg5 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_call_soon" (rt34) = .ok (m36, self37) rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "futures" r = .ok g38 { r with rt := rt39 }) →
    (∀ ctx, om.getAttr ctx (g38) "_set_result_unless_cancelled" (rt39) = .ok a41 rt40) →
    (methodParts (m36) (rt40) = .ok none (rt40)) →
    (isFunction (m36) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [a41, arg5, .none]) [] (rt40) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___wp : w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___spec := by
  unfold w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___code : Code :=
{
  name := "__init__"
  qualname := "_SSLProtocolTransport.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.bool false]
  names := #["_loop", "_ssl_protocol", "_closed"]
  localsplusnames := #["self", "loop", "ssl_protocol"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "_loop" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_ssl_protocol" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_closed" (.bool false) (rt2) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___wp : w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___spec := by
  unfold w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_code : Code :=
{
  name := "write"
  qualname := "_SSLProtocolTransport.write"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Write some data bytes to the transport.\n\nThis does not block; it buffers the data and arranges for it\nto be sent out asynchronously.\n", .str "data: expecting a bytes-like instance, got "]
  names := #["isinstance", "bytes", "bytearray", "memoryview", "TypeError", "type", "__name__", "_ssl_protocol", "_write_appdata"]
  localsplusnames := #["self", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt22 rt24 rt26 : Rt) (g1 arg1 g3 g5 g7 call9 g13 g15 call17 a20 fmt21 call23 ev25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_code) →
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
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str (String.join (([Val.str "data: expecting a bytes-like instance, got ", fmt21] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call23) (Val.null) (rt24) = .error (.exc ev25) rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .error (.exc (ev25)) (excFinalRt P { f with instrPtr := 67 } (ev25) (rt26))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 rt21 : Rt) (g1 arg1 g3 g5 g7 call9 arg0 a16 m18 self19 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_code) →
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
    (∀ ctx, om.isTrue ctx (arg1) (rt12) = .ok true rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "_ssl_protocol" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "_write_appdata" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) ({ rt17 with heap := (rt17).heap.push (.tuple ([arg1] : List Val).toArray) }) = .ok none ({ rt17 with heap := (rt17).heap.push (.tuple ([arg1] : List Val).toArray) })) →
    (isFunction (m18) ({ rt17 with heap := (rt17).heap.push (.tuple ([arg1] : List Val).toArray) }) = .ok false ({ rt17 with heap := (rt17).heap.push (.tuple ([arg1] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [.ref (rt17).heap.size]) [] ({ rt17 with heap := (rt17).heap.push (.tuple ([arg1] : List Val).toArray) }) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg1 g3 g5 g7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_code) →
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
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.isTrue ctx (arg1) (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_wp : w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_spec := by
  unfold w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17q-Lib-asyncio-proactor-events-py--ProactorDatagramTransport-sendto"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["_ProactorDatagramTransport.sendto"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 11 paths, sha256=f8ef1950ef6aaaa0)."
    source := "Lib/asyncio/proactor_events.py:_ProactorDatagramTransport.sendto"
    status := .proven
    prop := ``w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_spec
    thm := some ``w17q_Lib_asyncio_proactor_events_py__ProactorDatagramTransport_sendto_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-proactor-events-py-BaseProactorEventLoop---init--"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["BaseProactorEventLoop.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=09b35513b53657a7)."
    source := "Lib/asyncio/proactor_events.py:BaseProactorEventLoop.__init__"
    status := .proven
    prop := ``w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___spec
    thm := some ``w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop___init___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-proactor-events-py-BaseProactorEventLoop-close"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["BaseProactorEventLoop.close"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 5 paths, sha256=225ba2d80791ba4b)."
    source := "Lib/asyncio/proactor_events.py:BaseProactorEventLoop.close"
    status := .proven
    prop := ``w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_spec
    thm := some ``w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop_close_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-proactor-events-py-BaseProactorEventLoop--write-to-self"
    pyFile := "Lib/asyncio/proactor_events.py"
    pyFns := ["BaseProactorEventLoop._write_to_self"]
    statement := "Certified bytecode WP with E37 blind external spec (3/6 non-trivial mutants killed, 3 paths, sha256=b8d23ca753ca06f2)."
    source := "Lib/asyncio/proactor_events.py:BaseProactorEventLoop._write_to_self"
    status := .proven
    prop := ``w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_spec
    thm := some ``w17q_Lib_asyncio_proactor_events_py_BaseProactorEventLoop__write_to_self_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-queues-py-Queue---init--"
    pyFile := "Lib/asyncio/queues.py"
    pyFns := ["Queue.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=8bf6b935d8842064)."
    source := "Lib/asyncio/queues.py:Queue.__init__"
    status := .proven
    prop := ``w17q_Lib_asyncio_queues_py_Queue___init___spec
    thm := some ``w17q_Lib_asyncio_queues_py_Queue___init___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-queues-py-Queue--wakeup-next"
    pyFile := "Lib/asyncio/queues.py"
    pyFns := ["Queue._wakeup_next"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 5 paths, sha256=fb4f5586ef86735f)."
    source := "Lib/asyncio/queues.py:Queue._wakeup_next"
    status := .proven
    prop := ``w17q_Lib_asyncio_queues_py_Queue__wakeup_next_spec
    thm := some ``w17q_Lib_asyncio_queues_py_Queue__wakeup_next_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-queues-py-Queue---repr--"
    pyFile := "Lib/asyncio/queues.py"
    pyFns := ["Queue.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=c10923a35d5d0aa6)."
    source := "Lib/asyncio/queues.py:Queue.__repr__"
    status := .proven
    prop := ``w17q_Lib_asyncio_queues_py_Queue___repr___spec
    thm := some ``w17q_Lib_asyncio_queues_py_Queue___repr___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-runners-py-Runner-close"
    pyFile := "Lib/asyncio/runners.py"
    pyFns := ["Runner.close"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 4 paths, sha256=42dd2f12ee2518d9)."
    source := "Lib/asyncio/runners.py:Runner.close"
    status := .proven
    prop := ``w17q_Lib_asyncio_runners_py_Runner_close_spec
    thm := some ``w17q_Lib_asyncio_runners_py_Runner_close_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-runners-py-Runner--lazy-init"
    pyFile := "Lib/asyncio/runners.py"
    pyFns := ["Runner._lazy_init"]
    statement := "Certified bytecode WP with E37 blind external spec (11/12 non-trivial mutants killed, 9 paths, sha256=6602ad6684946d5c)."
    source := "Lib/asyncio/runners.py:Runner._lazy_init"
    status := .proven
    prop := ``w17q_Lib_asyncio_runners_py_Runner__lazy_init_spec
    thm := some ``w17q_Lib_asyncio_runners_py_Runner__lazy_init_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-runners-py-run"
    pyFile := "Lib/asyncio/runners.py"
    pyFns := ["run"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=f0496cee4405f036)."
    source := "Lib/asyncio/runners.py:run"
    status := .proven
    prop := ``w17q_Lib_asyncio_runners_py_run_spec
    thm := some ``w17q_Lib_asyncio_runners_py_run_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-runners-py--cancel-all-tasks"
    pyFile := "Lib/asyncio/runners.py"
    pyFns := ["_cancel_all_tasks"]
    statement := "Certified bytecode WP with E37 blind external spec (6/9 non-trivial mutants killed, 10 paths, sha256=caf19ad893b9ed6f)."
    source := "Lib/asyncio/runners.py:_cancel_all_tasks"
    status := .proven
    prop := ``w17q_Lib_asyncio_runners_py__cancel_all_tasks_spec
    thm := some ``w17q_Lib_asyncio_runners_py__cancel_all_tasks_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--test-selector-event"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_test_selector_event"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=d86bb994006ca5d9)."
    source := "Lib/asyncio/selector_events.py:_test_selector_event"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__test_selector_event_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__test_selector_event_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py-BaseSelectorEventLoop---init--"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["BaseSelectorEventLoop.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=bc17ab432982f76d)."
    source := "Lib/asyncio/selector_events.py:BaseSelectorEventLoop.__init__"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___spec
    thm := some ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop___init___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py-BaseSelectorEventLoop-close"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["BaseSelectorEventLoop.close"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 5 paths, sha256=13f39769a218536a)."
    source := "Lib/asyncio/selector_events.py:BaseSelectorEventLoop.close"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop_close_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py-BaseSelectorEventLoop--read-from-self"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["BaseSelectorEventLoop._read_from_self"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 6 paths, sha256=6a49b2268db34e34)."
    source := "Lib/asyncio/selector_events.py:BaseSelectorEventLoop._read_from_self"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__read_from_self_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py-BaseSelectorEventLoop--write-to-self"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["BaseSelectorEventLoop._write_to_self"]
    statement := "Certified bytecode WP with E37 blind external spec (3/6 non-trivial mutants killed, 3 paths, sha256=b8d23ca753ca06f2)."
    source := "Lib/asyncio/selector_events.py:BaseSelectorEventLoop._write_to_self"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__write_to_self_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py-BaseSelectorEventLoop--ensure-fd-no-transport"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["BaseSelectorEventLoop._ensure_fd_no_transport"]
    statement := "Certified bytecode WP with E37 blind external spec (5/7 non-trivial mutants killed, 7 paths, sha256=198e6d3ecd315ec3)."
    source := "Lib/asyncio/selector_events.py:BaseSelectorEventLoop._ensure_fd_no_transport"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__ensure_fd_no_transport_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py-BaseSelectorEventLoop--sock-accept"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["BaseSelectorEventLoop._sock_accept"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=fb7f5fc268ac0ec2)."
    source := "Lib/asyncio/selector_events.py:BaseSelectorEventLoop._sock_accept"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py_BaseSelectorEventLoop__sock_accept_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorTransport---init--"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorTransport.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (15/15 non-trivial mutants killed, 5 paths, sha256=3269a44739c7e937)."
    source := "Lib/asyncio/selector_events.py:_SelectorTransport.__init__"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorTransport___init___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorTransport-set-protocol"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorTransport.set_protocol"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=2ba3ac3224577cf8)."
    source := "Lib/asyncio/selector_events.py:_SelectorTransport.set_protocol"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorTransport_set_protocol_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorTransport---del--"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorTransport.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 4 paths, sha256=088ad76fc117ad0a)."
    source := "Lib/asyncio/selector_events.py:_SelectorTransport.__del__"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorTransport___del___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorTransport--fatal-error"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorTransport._fatal_error"]
    statement := "Certified bytecode WP with E37 blind external spec (8/9 non-trivial mutants killed, 4 paths, sha256=031b0380aaf7e9d5)."
    source := "Lib/asyncio/selector_events.py:_SelectorTransport._fatal_error"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorTransport__fatal_error_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorTransport--call-connection-lost"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorTransport._call_connection_lost"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 6 paths, sha256=65d8cc29072306c5)."
    source := "Lib/asyncio/selector_events.py:_SelectorTransport._call_connection_lost"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorTransport__call_connection_lost_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorSocketTransport---init--"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorSocketTransport.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 5 paths, sha256=d2416af1e25fe49c)."
    source := "Lib/asyncio/selector_events.py:_SelectorSocketTransport.__init__"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport___init___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorSocketTransport-set-protocol"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorSocketTransport.set_protocol"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=69deceaf01463c13)."
    source := "Lib/asyncio/selector_events.py:_SelectorSocketTransport.set_protocol"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_set_protocol_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorSocketTransport-writelines"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorSocketTransport.writelines"]
    statement := "Certified bytecode WP with E37 blind external spec (8/16 non-trivial mutants killed, 13 paths, sha256=5841e4f95335e7f6)."
    source := "Lib/asyncio/selector_events.py:_SelectorSocketTransport.writelines"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport_writelines_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorSocketTransport--call-connection-lost"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorSocketTransport._call_connection_lost"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=cd77b6e4dccfc72e)."
    source := "Lib/asyncio/selector_events.py:_SelectorSocketTransport._call_connection_lost"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorSocketTransport__call_connection_lost_wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-selector-events-py--SelectorDatagramTransport---init--"
    pyFile := "Lib/asyncio/selector_events.py"
    pyFns := ["_SelectorDatagramTransport.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=bde8b7dfdd8a674a)."
    source := "Lib/asyncio/selector_events.py:_SelectorDatagramTransport.__init__"
    status := .proven
    prop := ``w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___spec
    thm := some ``w17q_Lib_asyncio_selector_events_py__SelectorDatagramTransport___init___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-sslproto-py--SSLProtocolTransport---init--"
    pyFile := "Lib/asyncio/sslproto.py"
    pyFns := ["_SSLProtocolTransport.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4a1991b2c2635a18)."
    source := "Lib/asyncio/sslproto.py:_SSLProtocolTransport.__init__"
    status := .proven
    prop := ``w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___spec
    thm := some ``w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport___init___wp },
  { id := "bytecode-wp-w17q-Lib-asyncio-sslproto-py--SSLProtocolTransport-write"
    pyFile := "Lib/asyncio/sslproto.py"
    pyFns := ["_SSLProtocolTransport.write"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 4 paths, sha256=750d12ed1957e4c6)."
    source := "Lib/asyncio/sslproto.py:_SSLProtocolTransport.write"
    status := .proven
    prop := ``w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_spec
    thm := some ``w17q_Lib_asyncio_sslproto_py__SSLProtocolTransport_write_wp }
]

end PyLean.Bytecode.Wave17q
