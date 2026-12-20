import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 18 (Wave18c): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave18c

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_code : Code :=
{
  name := "shutdown"
  qualname := "TransportSocket.shutdown"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_sock", "shutdown"]
  localsplusnames := #["self", "how"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "shutdown" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_wp : w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_spec := by
  unfold w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_code : Code :=
{
  name := "getpeername"
  qualname := "TransportSocket.getpeername"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_sock", "getpeername"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getpeername" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_wp : w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_spec := by
  unfold w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_code : Code :=
{
  name := "getsockname"
  qualname := "TransportSocket.getsockname"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_sock", "getsockname"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sock" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getsockname" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_wp : w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_spec := by
  unfold w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_code : Code :=
{
  name := "waitstatus_to_exitcode"
  qualname := "waitstatus_to_exitcode"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["os", "waitstatus_to_exitcode", "ValueError"]
  localsplusnames := #["status"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 21, 25, 0, 153, 13, 41, 3, 168, 1, 41, 3]
}

def w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "waitstatus_to_exitcode" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (arg0) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_wp : w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_spec := by
  unfold w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_code : Code :=
{
  name := "_make_read_pipe_transport"
  qualname := "_UnixSelectorEventLoop._make_read_pipe_transport"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none]
  names := #["_UnixReadPipeTransport"]
  localsplusnames := #["self", "pipe", "protocol", "waiter", "extra"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_UnixReadPipeTransport" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 arg0 arg1 arg2 arg3 arg4 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_UnixReadPipeTransport" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2, arg3, arg4]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_wp : w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_spec := by
  unfold w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_code : Code :=
{
  name := "_make_write_pipe_transport"
  qualname := "_UnixSelectorEventLoop._make_write_pipe_transport"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none]
  names := #["_UnixWritePipeTransport"]
  localsplusnames := #["self", "pipe", "protocol", "waiter", "extra"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_UnixWritePipeTransport" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 arg0 arg1 arg2 arg3 arg4 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_UnixWritePipeTransport" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, arg1, arg2, arg3, arg4]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_wp : w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_spec := by
  unfold w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_code : Code :=
{
  name := "is_reading"
  qualname := "_UnixReadPipeTransport.is_reading"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_paused", "_closing"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_paused" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt10 : Rt) (arg0 a2 a8 : Val) (tb3 tb9 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_paused" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok tb3 rt4) →
    (∀ ctx, om.isTrue ctx (.bool (!(tb3))) (rt4) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_closing" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.isTrue ctx (a8) (rt7) = .ok tb9 rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.bool (!(tb9))) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 : Rt) (arg0 a2 : Val) (tb3 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_paused" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok tb3 rt4) →
    (∀ ctx, om.isTrue ctx (.bool (!(tb3))) (rt4) = .ok false rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.bool (!(tb3))) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_wp : w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_spec := by
  unfold w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_code : Code :=
{
  name := "set_protocol"
  qualname := "_UnixReadPipeTransport.set_protocol"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_protocol"]
  localsplusnames := #["self", "protocol"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_wp : w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_spec := by
  unfold w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_code : Code :=
{
  name := "get_write_buffer_size"
  qualname := "_UnixWritePipeTransport.get_write_buffer_size"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["len", "_buffer"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_buffer" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_wp : w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_spec := by
  unfold w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_code : Code :=
{
  name := "set_protocol"
  qualname := "_UnixWritePipeTransport.set_protocol"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_protocol"]
  localsplusnames := #["self", "protocol"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_protocol" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_wp : w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_spec := by
  unfold w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_code : Code :=
{
  name := "abort"
  qualname := "_UnixWritePipeTransport.abort"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_close"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_close" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_close" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.none]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_wp : w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_spec := by
  unfold w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_bdb_py_Bdb_reset_code : Code :=
{
  name := "reset"
  qualname := "Bdb.reset"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set values of attributes as ready to start debugging."]
  names := #["linecache", "checkcache", "botframe", "_set_stopinfo"]
  localsplusnames := #["self", "linecache"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_bdb_py_Bdb_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (mod1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "linecache" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "checkcache" (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt9 rt13 : Rt) (mod1 m4 self5 call6 arg0 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx (fr : Frame), om.importName ctx fr "linecache" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "checkcache" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "botframe" (.none) (rt7) = .ok () rt8) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_stopinfo" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.none, .none]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w18c_Lib_bdb_py_Bdb_reset_wp : w18c_Lib_bdb_py_Bdb_reset_spec := by
  unfold w18c_Lib_bdb_py_Bdb_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_bdb_py_Bdb_set_next_code (k_1 : Val) : Code :=
{
  name := "set_next"
  qualname := "Bdb.set_next"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Stop on the next line in or below the given frame.", k_1]
  names := #["_set_stopinfo", "f_lineno"]
  localsplusnames := #["self", "frame"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_bdb_py_Bdb_set_next_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb_set_next_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_stopinfo" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 : Rt) (k_1 arg0 m2 self3 arg1 a5 callkw7 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb_set_next_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_stopinfo" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg1) "f_lineno" (rt1) = .ok a5 rt4) →
    (kwNames (k_1) (rt4) = .ok kw6 (rt4)) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, .none, arg1, a5]) kw6 (rt4) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18c_Lib_bdb_py_Bdb_set_next_wp : w18c_Lib_bdb_py_Bdb_set_next_spec := by
  unfold w18c_Lib_bdb_py_Bdb_set_next_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_bdb_py_Bdb__load_breaks_code : Code :=
{
  name := "_load_breaks"
  qualname := "Bdb._load_breaks"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Apply all breakpoints (set in other instances) to this one.\n\nPopulates this instance's breaks list from the Breakpoint class's\nlist, which can have breakpoints set by another Bdb instance. This\nis necessary for interactive sessions to keep the breakpoints\nactive across multiple calls to run().\n"]
  names := #["Breakpoint", "bplist", "keys", "_add_to_breaks"]
  localsplusnames := #["self", "filename", "lineno"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_bdb_py_Bdb__load_breaks_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb__load_breaks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt12 rt13 : Rt) (g1 a4 m6 self7 call8 it10 idx11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb__load_breaks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "bplist" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "keys" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call8) : RM (List Val)) (rt9) = .ok [it10, idx11] rt12) →
    (∀ e, (virtualNext e (it10) (idx11) : RM (Option (Val × Val))) (rt12) = .ok none rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt12 rt15 rt18 rt19 rt23 rt24 : Rt) (g1 a4 m6 self7 call8 it10 idx11 item13 idx14 u16 u17 arg0 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb__load_breaks_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Breakpoint" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "bplist" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "keys" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call8) : RM (List Val)) (rt9) = .ok [it10, idx11] rt12) →
    (∀ e, (virtualNext e (it10) (idx11) : RM (Option (Val × Val))) (rt12) = .ok (some (item13, idx14)) rt15) →
    (∀ ctx, (unpackIterable om ctx (item13) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_add_to_breaks" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [u16, u17]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ((rt23).pendingExc = .null) →
    (∀ e, (virtualNext e (it10) (idx14) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w18c_Lib_bdb_py_Bdb__load_breaks_wp : w18c_Lib_bdb_py_Bdb__load_breaks_spec := by
  unfold w18c_Lib_bdb_py_Bdb__load_breaks_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_bdb_py_Bdb_runctx_code : Code :=
{
  name := "runctx"
  qualname := "Bdb.runctx"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "For backwards-compatibility.  Defers to run()."]
  names := #["run"]
  localsplusnames := #["self", "cmd", "globals", "locals"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_bdb_py_Bdb_runctx_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb_runctx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "run" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 arg3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_bdb_py_Bdb_runctx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "run" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2, arg3]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18c_Lib_bdb_py_Bdb_runctx_wp : w18c_Lib_bdb_py_Bdb_runctx_spec := by
  unfold w18c_Lib_bdb_py_Bdb_runctx_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_cmd_py_Cmd_completedefault_code : Code :=
{
  name := "completedefault"
  qualname := "Cmd.completedefault"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.str "Method called to complete an input line when no command-specific\ncomplete_*() method is available.\n\nBy default, it returns an empty list.\n\n"]
  names := #[]
  localsplusnames := #["self", "ignored"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_cmd_py_Cmd_completedefault_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_cmd_py_Cmd_completedefault_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) } with pyRecursionRemaining := ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }).pyRecursionRemaining + 1 }

theorem w18c_Lib_cmd_py_Cmd_completedefault_wp : w18c_Lib_cmd_py_Cmd_completedefault_spec := by
  unfold w18c_Lib_cmd_py_Cmd_completedefault_spec
  intros
  bytecode_wp


def w18c_Lib_cmd_py_Cmd_get_names_code : Code :=
{
  name := "get_names"
  qualname := "Cmd.get_names"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["dir", "__class__"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_cmd_py_Cmd_get_names_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_cmd_py_Cmd_get_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_cmd_py_Cmd_get_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18c_Lib_cmd_py_Cmd_get_names_wp : w18c_Lib_cmd_py_Cmd_get_names_spec := by
  unfold w18c_Lib_cmd_py_Cmd_get_names_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_code_py_InteractiveInterpreter_write_code : Code :=
{
  name := "write"
  qualname := "InteractiveInterpreter.write"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Write a string.\n\nThe base implementation writes to sys.stderr; a subclass may\nreplace this with a different implementation.\n\n"]
  names := #["sys", "stderr", "write"]
  localsplusnames := #["self", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_code_py_InteractiveInterpreter_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_code_py_InteractiveInterpreter_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 : Rt) (g1 a4 m6 self7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_code_py_InteractiveInterpreter_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "sys" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stderr" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "write" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18c_Lib_code_py_InteractiveInterpreter_write_wp : w18c_Lib_code_py_InteractiveInterpreter_write_spec := by
  unfold w18c_Lib_code_py_InteractiveInterpreter_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_code_py_InteractiveConsole_resetbuffer_code : Code :=
{
  name := "resetbuffer"
  qualname := "InteractiveConsole.resetbuffer"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Reset the input buffer."]
  names := #["buffer"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_code_py_InteractiveConsole_resetbuffer_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_code_py_InteractiveConsole_resetbuffer_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "buffer" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_code_py_InteractiveConsole_resetbuffer_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "buffer" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18c_Lib_code_py_InteractiveConsole_resetbuffer_wp : w18c_Lib_code_py_InteractiveConsole_resetbuffer_spec := by
  unfold w18c_Lib_code_py_InteractiveConsole_resetbuffer_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_codeop_py_CommandCompiler___init___code : Code :=
{
  name := "__init__"
  qualname := "CommandCompiler.__init__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["Compile", "compiler"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_codeop_py_CommandCompiler___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_codeop_py_CommandCompiler___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Compile" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 : Rt) (g1 call3 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_codeop_py_CommandCompiler___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Compile" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "compiler" (call3) (rt4) = .ok () rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18c_Lib_codeop_py_CommandCompiler___init___wp : w18c_Lib_codeop_py_CommandCompiler___init___spec := by
  unfold w18c_Lib_codeop_py_CommandCompiler___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_futures__base_py__result_or_cancel_code : Code :=
{
  name := "_result_or_cancel"
  qualname := "_result_or_cancel"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["result", "cancel"]
  localsplusnames := #["fut", "timeout"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .DELETE_FAST, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .DELETE_FAST, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[132, 16, 38, 0, 148, 16, 59, 0, 166, 18, 56, 3, 184, 3, 59, 0, 187, 3, 62, 3]
}

def w18c_Lib_concurrent_futures__base_py__result_or_cancel_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (arg0 m2 self3 arg1 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_futures__base_py__result_or_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "result" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "cancel" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ((arg0 == .null) = false) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call4) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (arg0 ev1 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_futures__base_py__result_or_cancel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "result" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "cancel" (setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2))) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ((arg0 == .null) = false) →
    (0 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)))) (setExcInfoVal (ev1) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7))) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)))) (setExcInfoVal (ev1) (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 5 } (ev1) (rt2)))) (rt7)))).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_futures__base_py__result_or_cancel_wp : w18c_Lib_concurrent_futures__base_py__result_or_cancel_spec := by
  unfold w18c_Lib_concurrent_futures__base_py__result_or_cancel_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_futures__base_py_Future___init___code : Code :=
{
  name := "__init__"
  qualname := "Future.__init__"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Initializes the future. Should not be called by clients."]
  names := #["threading", "Condition", "_condition", "PENDING", "_state", "_result", "_exception", "_waiters", "_done_callbacks"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_futures__base_py_Future___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_futures__base_py_Future___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "threading" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt9 rt10 rt11 rt12 rt13 rt14 : Rt) (g1 a4 call5 arg0 g8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_futures__base_py_Future___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "threading" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "Condition" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_condition" (call5) (rt6) = .ok () rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "PENDING" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_state" (g8) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_result" (.none) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_exception" (.none) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_waiters" (.ref (rt12).heap.size) ({ rt12 with heap := (rt12).heap.push (.list ([] : List Val).toArray) }) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_done_callbacks" (.ref (rt13).heap.size) ({ rt13 with heap := (rt13).heap.push (.list ([] : List Val).toArray) }) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_futures__base_py_Future___init___wp : w18c_Lib_concurrent_futures__base_py_Future___init___spec := by
  unfold w18c_Lib_concurrent_futures__base_py_Future___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters___init___py_get_current_code (k_1 : Val) : Code :=
{
  name := "get_current"
  qualname := "get_current"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Return the currently running interpreter.", k_1]
  names := #["_interpreters", "get_current", "Interpreter"]
  localsplusnames := #["id", "whence"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_interpreters___init___py_get_current_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_get_current_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_interpreters" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt11 rt14 : Rt) (k_1 g1 a4 call5 u7 u8 g10 callkw13 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_get_current_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_interpreters" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "get_current" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call5) 2 none : RM (List Val)) (rt6) = .ok [u7, u8] rt9) →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "Interpreter" r = .ok g10 { r with rt := rt11 }) →
    (kwNames (k_1) (rt11) = .ok kw12 (rt11)) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [u7, u8]) kw12 (rt11) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (callkw13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters___init___py_get_current_wp : w18c_Lib_concurrent_interpreters___init___py_get_current_spec := by
  unfold w18c_Lib_concurrent_interpreters___init___py_get_current_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___code : Code :=
{
  name := "__reduce__"
  qualname := "Interpreter.__reduce__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["type", "_id"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 : Rt) (g1 arg0 call3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "_id" (rt4) = .ok a6 rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.ref ({ rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) }).heap.size) { { { rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) } with heap := ({ rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) }).heap.push (.tuple ([call3, .ref (rt5).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) } with heap := ({ rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) }).heap.push (.tuple ([call3, .ref (rt5).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___wp : w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___spec := by
  unfold w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_code : Code :=
{
  name := "is_running"
  qualname := "Interpreter.is_running"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return whether or not the identified interpreter is running."]
  names := #["_interpreters", "is_running", "_id"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_interpreters" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (g1 a4 arg0 a6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_interpreters" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "is_running" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_id" (rt3) = .ok a6 rt5) →
    (methodParts (a4) (rt5) = .ok none (rt5)) →
    (isFunction (a4) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_wp : w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_spec := by
  unfold w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_code : Code :=
{
  name := "call"
  qualname := "Interpreter.call"
  flags := 201326607
  argcount := 2
  posonlyargcount := 2
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Call the object in the interpreter with given args/kwargs.\n\nNearly all callables, args, kwargs, and return values are\nsupported.  All \"shareable\" objects are supported, as are\n\"stateless\" functions (meaning non-closures that do not use\nany globals).  This method will fall back to pickle.\n\nIf the callable raises an exception then the error display\n(including full traceback) is sent back between the interpreters\nand an ExecutionFailed exception is raised, much like what\nhappens with Interpreter.exec().\n"]
  names := #["_call"]
  localsplusnames := #["self", "callable", "args", "kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_call" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 arg3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "_call" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2, arg3]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_wp : w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_spec := by
  unfold w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_code (k_1 : Val) : Code :=
{
  name := "call_in_thread"
  qualname := "Interpreter.call_in_thread"
  flags := 201326607
  argcount := 2
  posonlyargcount := 2
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return a new thread that calls the object in the interpreter.\n\nThe return value and any raised exception are discarded.\n", k_1]
  names := #["threading", "Thread", "_call", "start"]
  localsplusnames := #["self", "callable", "args", "kwargs", "t"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "threading" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt14 : Rt) (k_1 g1 a4 arg0 a6 arg1 arg2 arg3 callkw8 m11 self12 call13 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "threading" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "Thread" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_call" (rt3) = .ok a6 rt5) →
    (kwNames (k_1) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }) = .ok kw7 ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) })) →
    (methodParts (a4) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }) = .ok none ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) })) →
    (isFunction (a4) ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }) = .ok false ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [a6, .ref (rt5).heap.size]) kw7 ({ rt5 with heap := (rt5).heap.push (.tuple ([arg1, arg2, arg3] : List Val).toArray) }) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw8) "start" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (callkw8) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_wp : w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_spec := by
  unfold w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___code : Code :=
{
  name := "__reduce__"
  qualname := "Queue.__reduce__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["type", "_id"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 : Rt) (g1 arg0 call3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "_id" (rt4) = .ok a6 rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.ref ({ rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) }).heap.size) { { { rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) } with heap := ({ rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) }).heap.push (.tuple ([call3, .ref (rt5).heap.size] : List Val).toArray) } with pyRecursionRemaining := ({ { rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) } with heap := ({ rt5 with heap := (rt5).heap.push (.tuple ([a6] : List Val).toArray) }).heap.push (.tuple ([call3, .ref (rt5).heap.size] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___wp : w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___spec := by
  unfold w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_code : Code :=
{
  name := "maxsize"
  qualname := "Queue.maxsize"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["_maxsize", "AttributeError", "_queues", "get_maxsize", "_id"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 11, 15, 0, 143, 60, 65, 14, 3, 193, 13, 1, 65, 14, 3]
}

def w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_maxsize" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (a2) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt15 rt16 rt17 : Rt) (arg0 ev1 g3 g8 a11 a13 call14 a18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_maxsize" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_queues" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "get_maxsize" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "_id" (rt10) = .ok a13 rt12) →
    (methodParts (a11) (rt12) = .ok none (rt12)) →
    (isFunction (a11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [a13]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_maxsize" (call14) (rt15) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_maxsize" (rt16) = .ok a18 rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (a18) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt17) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt17)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_maxsize" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_wp : w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_spec := by
  unfold w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18c_Lib_concurrent_interpreters__queues_py_Queue_full_code : Code :=
{
  name := "full"
  qualname := "Queue.full"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_queues", "is_full", "_id"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18c_Lib_concurrent_interpreters__queues_py_Queue_full_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters__queues_py_Queue_full_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_queues" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (g1 a4 arg0 a6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18c_Lib_concurrent_interpreters__queues_py_Queue_full_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_queues" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "is_full" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_id" (rt3) = .ok a6 rt5) →
    (methodParts (a4) (rt5) = .ok none (rt5)) →
    (isFunction (a4) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18c_Lib_concurrent_interpreters__queues_py_Queue_full_wp : w18c_Lib_concurrent_interpreters__queues_py_Queue_full_spec := by
  unfold w18c_Lib_concurrent_interpreters__queues_py_Queue_full_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w18c-Lib-asyncio-trsock-py-TransportSocket-shutdown"
    pyFile := "Lib/asyncio/trsock.py"
    pyFns := ["TransportSocket.shutdown"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0a79680814c1355f)."
    source := "Lib/asyncio/trsock.py:TransportSocket.shutdown"
    status := .proven
    prop := ``w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_spec
    thm := some ``w18c_Lib_asyncio_trsock_py_TransportSocket_shutdown_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-trsock-py-TransportSocket-getpeername"
    pyFile := "Lib/asyncio/trsock.py"
    pyFns := ["TransportSocket.getpeername"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4214e3ae64a6f77e)."
    source := "Lib/asyncio/trsock.py:TransportSocket.getpeername"
    status := .proven
    prop := ``w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_spec
    thm := some ``w18c_Lib_asyncio_trsock_py_TransportSocket_getpeername_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-trsock-py-TransportSocket-getsockname"
    pyFile := "Lib/asyncio/trsock.py"
    pyFns := ["TransportSocket.getsockname"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4214e3ae64a6f77e)."
    source := "Lib/asyncio/trsock.py:TransportSocket.getsockname"
    status := .proven
    prop := ``w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_spec
    thm := some ``w18c_Lib_asyncio_trsock_py_TransportSocket_getsockname_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py-waitstatus-to-exitcode"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["waitstatus_to_exitcode"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=7afaf02e80735172)."
    source := "Lib/asyncio/unix_events.py:waitstatus_to_exitcode"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py_waitstatus_to_exitcode_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py--UnixSelectorEventLoop--make-read-pipe-transport"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["_UnixSelectorEventLoop._make_read_pipe_transport"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f84b067f88b8ef18)."
    source := "Lib/asyncio/unix_events.py:_UnixSelectorEventLoop._make_read_pipe_transport"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_read_pipe_transport_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py--UnixSelectorEventLoop--make-write-pipe-transport"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["_UnixSelectorEventLoop._make_write_pipe_transport"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f84b067f88b8ef18)."
    source := "Lib/asyncio/unix_events.py:_UnixSelectorEventLoop._make_write_pipe_transport"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py__UnixSelectorEventLoop__make_write_pipe_transport_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py--UnixReadPipeTransport-is-reading"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["_UnixReadPipeTransport.is_reading"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=d9cd282e2d5968db)."
    source := "Lib/asyncio/unix_events.py:_UnixReadPipeTransport.is_reading"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_is_reading_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py--UnixReadPipeTransport-set-protocol"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["_UnixReadPipeTransport.set_protocol"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/asyncio/unix_events.py:_UnixReadPipeTransport.set_protocol"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py__UnixReadPipeTransport_set_protocol_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py--UnixWritePipeTransport-get-write-buffer-size"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["_UnixWritePipeTransport.get_write_buffer_size"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/asyncio/unix_events.py:_UnixWritePipeTransport.get_write_buffer_size"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_get_write_buffer_size_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py--UnixWritePipeTransport-set-protocol"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["_UnixWritePipeTransport.set_protocol"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/asyncio/unix_events.py:_UnixWritePipeTransport.set_protocol"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_set_protocol_wp },
  { id := "bytecode-wp-w18c-Lib-asyncio-unix-events-py--UnixWritePipeTransport-abort"
    pyFile := "Lib/asyncio/unix_events.py"
    pyFns := ["_UnixWritePipeTransport.abort"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=cfa888a55b5a130e)."
    source := "Lib/asyncio/unix_events.py:_UnixWritePipeTransport.abort"
    status := .proven
    prop := ``w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_spec
    thm := some ``w18c_Lib_asyncio_unix_events_py__UnixWritePipeTransport_abort_wp },
  { id := "bytecode-wp-w18c-Lib-bdb-py-Bdb-reset"
    pyFile := "Lib/bdb.py"
    pyFns := ["Bdb.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 2 paths, sha256=ce571bac9fa5ef31)."
    source := "Lib/bdb.py:Bdb.reset"
    status := .proven
    prop := ``w18c_Lib_bdb_py_Bdb_reset_spec
    thm := some ``w18c_Lib_bdb_py_Bdb_reset_wp },
  { id := "bytecode-wp-w18c-Lib-bdb-py-Bdb-set-next"
    pyFile := "Lib/bdb.py"
    pyFns := ["Bdb.set_next"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7ba30384d7858b4e)."
    source := "Lib/bdb.py:Bdb.set_next"
    status := .proven
    prop := ``w18c_Lib_bdb_py_Bdb_set_next_spec
    thm := some ``w18c_Lib_bdb_py_Bdb_set_next_wp },
  { id := "bytecode-wp-w18c-Lib-bdb-py-Bdb--load-breaks"
    pyFile := "Lib/bdb.py"
    pyFns := ["Bdb._load_breaks"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=61d637ab23dd7211)."
    source := "Lib/bdb.py:Bdb._load_breaks"
    status := .proven
    prop := ``w18c_Lib_bdb_py_Bdb__load_breaks_spec
    thm := some ``w18c_Lib_bdb_py_Bdb__load_breaks_wp },
  { id := "bytecode-wp-w18c-Lib-bdb-py-Bdb-runctx"
    pyFile := "Lib/bdb.py"
    pyFns := ["Bdb.runctx"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=d86308ba1a93b562)."
    source := "Lib/bdb.py:Bdb.runctx"
    status := .proven
    prop := ``w18c_Lib_bdb_py_Bdb_runctx_spec
    thm := some ``w18c_Lib_bdb_py_Bdb_runctx_wp },
  { id := "bytecode-wp-w18c-Lib-cmd-py-Cmd-completedefault"
    pyFile := "Lib/cmd.py"
    pyFns := ["Cmd.completedefault"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=120494a88c772139)."
    source := "Lib/cmd.py:Cmd.completedefault"
    status := .proven
    prop := ``w18c_Lib_cmd_py_Cmd_completedefault_spec
    thm := some ``w18c_Lib_cmd_py_Cmd_completedefault_wp },
  { id := "bytecode-wp-w18c-Lib-cmd-py-Cmd-get-names"
    pyFile := "Lib/cmd.py"
    pyFns := ["Cmd.get_names"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/cmd.py:Cmd.get_names"
    status := .proven
    prop := ``w18c_Lib_cmd_py_Cmd_get_names_spec
    thm := some ``w18c_Lib_cmd_py_Cmd_get_names_wp },
  { id := "bytecode-wp-w18c-Lib-code-py-InteractiveInterpreter-write"
    pyFile := "Lib/code.py"
    pyFns := ["InteractiveInterpreter.write"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a628c38716e0f446)."
    source := "Lib/code.py:InteractiveInterpreter.write"
    status := .proven
    prop := ``w18c_Lib_code_py_InteractiveInterpreter_write_spec
    thm := some ``w18c_Lib_code_py_InteractiveInterpreter_write_wp },
  { id := "bytecode-wp-w18c-Lib-code-py-InteractiveConsole-resetbuffer"
    pyFile := "Lib/code.py"
    pyFns := ["InteractiveConsole.resetbuffer"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5baffd6799390d73)."
    source := "Lib/code.py:InteractiveConsole.resetbuffer"
    status := .proven
    prop := ``w18c_Lib_code_py_InteractiveConsole_resetbuffer_spec
    thm := some ``w18c_Lib_code_py_InteractiveConsole_resetbuffer_wp },
  { id := "bytecode-wp-w18c-Lib-codeop-py-CommandCompiler---init--"
    pyFile := "Lib/codeop.py"
    pyFns := ["CommandCompiler.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=80dba7cb7c366fa7)."
    source := "Lib/codeop.py:CommandCompiler.__init__"
    status := .proven
    prop := ``w18c_Lib_codeop_py_CommandCompiler___init___spec
    thm := some ``w18c_Lib_codeop_py_CommandCompiler___init___wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-futures--base-py--result-or-cancel"
    pyFile := "Lib/concurrent/futures/_base.py"
    pyFns := ["_result_or_cancel"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 2 paths, sha256=92a360cd6f8d8ed5)."
    source := "Lib/concurrent/futures/_base.py:_result_or_cancel"
    status := .proven
    prop := ``w18c_Lib_concurrent_futures__base_py__result_or_cancel_spec
    thm := some ``w18c_Lib_concurrent_futures__base_py__result_or_cancel_wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-futures--base-py-Future---init--"
    pyFile := "Lib/concurrent/futures/_base.py"
    pyFns := ["Future.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/6 non-trivial mutants killed, 2 paths, sha256=3a675759f820e246)."
    source := "Lib/concurrent/futures/_base.py:Future.__init__"
    status := .proven
    prop := ``w18c_Lib_concurrent_futures__base_py_Future___init___spec
    thm := some ``w18c_Lib_concurrent_futures__base_py_Future___init___wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters---init---py-get-current"
    pyFile := "Lib/concurrent/interpreters/__init__.py"
    pyFns := ["get_current"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a92d3d258978a053)."
    source := "Lib/concurrent/interpreters/__init__.py:get_current"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters___init___py_get_current_spec
    thm := some ``w18c_Lib_concurrent_interpreters___init___py_get_current_wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters---init---py-Interpreter---reduce--"
    pyFile := "Lib/concurrent/interpreters/__init__.py"
    pyFns := ["Interpreter.__reduce__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f5198f17c0ffbd10)."
    source := "Lib/concurrent/interpreters/__init__.py:Interpreter.__reduce__"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___spec
    thm := some ``w18c_Lib_concurrent_interpreters___init___py_Interpreter___reduce___wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters---init---py-Interpreter-is-running"
    pyFile := "Lib/concurrent/interpreters/__init__.py"
    pyFns := ["Interpreter.is_running"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=eaef807c119e4e7a)."
    source := "Lib/concurrent/interpreters/__init__.py:Interpreter.is_running"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_spec
    thm := some ``w18c_Lib_concurrent_interpreters___init___py_Interpreter_is_running_wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters---init---py-Interpreter-call"
    pyFile := "Lib/concurrent/interpreters/__init__.py"
    pyFns := ["Interpreter.call"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1ef9107d85964760)."
    source := "Lib/concurrent/interpreters/__init__.py:Interpreter.call"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_spec
    thm := some ``w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters---init---py-Interpreter-call-in-thread"
    pyFile := "Lib/concurrent/interpreters/__init__.py"
    pyFns := ["Interpreter.call_in_thread"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8655c72f7a4451c0)."
    source := "Lib/concurrent/interpreters/__init__.py:Interpreter.call_in_thread"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_spec
    thm := some ``w18c_Lib_concurrent_interpreters___init___py_Interpreter_call_in_thread_wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters--queues-py-Queue---reduce--"
    pyFile := "Lib/concurrent/interpreters/_queues.py"
    pyFns := ["Queue.__reduce__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f5198f17c0ffbd10)."
    source := "Lib/concurrent/interpreters/_queues.py:Queue.__reduce__"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___spec
    thm := some ``w18c_Lib_concurrent_interpreters__queues_py_Queue___reduce___wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters--queues-py-Queue-maxsize"
    pyFile := "Lib/concurrent/interpreters/_queues.py"
    pyFns := ["Queue.maxsize"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=287bc5d8e7521092)."
    source := "Lib/concurrent/interpreters/_queues.py:Queue.maxsize"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_spec
    thm := some ``w18c_Lib_concurrent_interpreters__queues_py_Queue_maxsize_wp },
  { id := "bytecode-wp-w18c-Lib-concurrent-interpreters--queues-py-Queue-full"
    pyFile := "Lib/concurrent/interpreters/_queues.py"
    pyFns := ["Queue.full"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=eaef807c119e4e7a)."
    source := "Lib/concurrent/interpreters/_queues.py:Queue.full"
    status := .proven
    prop := ``w18c_Lib_concurrent_interpreters__queues_py_Queue_full_spec
    thm := some ``w18c_Lib_concurrent_interpreters__queues_py_Queue_full_wp }
]

end PyLean.Bytecode.Wave18c
