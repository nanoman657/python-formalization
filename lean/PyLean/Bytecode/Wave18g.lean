import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 18 (Wave18g): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave18g

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w18g_Lib_imaplib_py_IMAP4_response_code : Code :=
{
  name := "response"
  qualname := "IMAP4.response"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return data for response 'code' if received, or None.\n\nOld value for response 'code' is cleared.\n\n(code, [data]) = <instance>.response(code)\n"]
  names := #["_untagged_response", "upper"]
  localsplusnames := #["self", "code"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_imaplib_py_IMAP4_response_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_response_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 : Rt) (arg0 m2 self3 arg1 m5 self6 call7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_response_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg1) "upper" ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, .ref (rt1).heap.size, call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18g_Lib_imaplib_py_IMAP4_response_wp : w18g_Lib_imaplib_py_IMAP4_response_spec := by
  unfold w18g_Lib_imaplib_py_IMAP4_response_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_imaplib_py_IMAP4_stream_read_code : Code :=
{
  name := "read"
  qualname := "IMAP4_stream.read"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Read 'size' bytes from remote."]
  names := #["readfile", "read"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_imaplib_py_IMAP4_stream_read_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "readfile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "readfile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "read" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18g_Lib_imaplib_py_IMAP4_stream_read_wp : w18g_Lib_imaplib_py_IMAP4_stream_read_spec := by
  unfold w18g_Lib_imaplib_py_IMAP4_stream_read_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_imaplib_py_IMAP4_stream_readline_code : Code :=
{
  name := "readline"
  qualname := "IMAP4_stream.readline"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Read line from remote."]
  names := #["readfile", "readline"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_imaplib_py_IMAP4_stream_readline_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "readfile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "readfile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "readline" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18g_Lib_imaplib_py_IMAP4_stream_readline_wp : w18g_Lib_imaplib_py_IMAP4_stream_readline_spec := by
  unfold w18g_Lib_imaplib_py_IMAP4_stream_readline_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_imaplib_py_IMAP4_stream_send_code : Code :=
{
  name := "send"
  qualname := "IMAP4_stream.send"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Send data to remote."]
  names := #["writefile", "write", "flush"]
  localsplusnames := #["self", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_imaplib_py_IMAP4_stream_send_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_send_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "writefile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt14 : Rt) (arg0 a2 m4 self5 arg1 call6 a9 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_send_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "writefile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "write" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "writefile" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "flush" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18g_Lib_imaplib_py_IMAP4_stream_send_wp : w18g_Lib_imaplib_py_IMAP4_stream_send_spec := by
  unfold w18g_Lib_imaplib_py_IMAP4_stream_send_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_imaplib_py_IMAP4_stream_shutdown_code : Code :=
{
  name := "shutdown"
  qualname := "IMAP4_stream.shutdown"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Close I/O established in \"open\"."]
  names := #["readfile", "close", "writefile", "process", "wait"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_imaplib_py_IMAP4_stream_shutdown_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "readfile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt14 rt15 rt17 rt21 : Rt) (arg0 a2 m4 self5 call6 a9 m11 self12 call13 a16 m18 self19 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_imaplib_py_IMAP4_stream_shutdown_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "readfile" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "close" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "writefile" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "close" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "process" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getMethod ctx (a16) "wait" (rt15) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w18g_Lib_imaplib_py_IMAP4_stream_shutdown_wp : w18g_Lib_imaplib_py_IMAP4_stream_shutdown_spec := by
  unfold w18g_Lib_imaplib_py_IMAP4_stream_shutdown_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_py__new_module_code : Code :=
{
  name := "_new_module"
  qualname := "_new_module"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["type", "sys"]
  localsplusnames := #["name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_py__new_module_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__new_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 g3 call5 arg0 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__new_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (methodParts (call5) (rt6) = .ok none (rt6)) →
    (isFunction (call5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (call5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_py__new_module_wp : w18g_Lib_importlib__bootstrap_py__new_module_spec := by
  unfold w18g_Lib_importlib__bootstrap_py__new_module_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_code : Code :=
{
  name := "locked"
  qualname := "_ModuleLock.locked"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["bool", "count"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "bool" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "bool" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "count" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_wp : w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_spec := by
  unfold w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_py__load_code : Code :=
{
  name := "_load"
  qualname := "_load"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return a new module object, loaded by the spec's loader.\n\nThe module is not added to its parent.\n\nIf a module is already in sys.modules, that existing module gets\nclobbered.\n\n"]
  names := #["_ModuleLockManager", "name", "_load_unlocked"]
  localsplusnames := #["spec"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_SPECIAL, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .SWAP, arg := 3 }, { op := .LOAD_SPECIAL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .WITH_EXCEPT_START, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RERAISE, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[159, 11, 53, 5, 181, 11, 65, 6, 9]
}

def w18g_Lib_importlib__bootstrap_py__load_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__load_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ModuleLockManager" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg0 a4 call5 sm7 sself8 sm10 sself11 call13 g15 call17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__load_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ModuleLockManager" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.lookupSpecial ctx (call5) (specialName 1) (rt6) = .ok (some (sm7, sself8)) rt9) →
    (∀ ctx, om.lookupSpecial ctx (call5) (specialName 0) (rt9) = .ok (some (sm10, sself11)) rt12) →
    (methodParts (sm10) (rt12) = .ok none (rt12)) →
    (isFunction (sm10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (sm10) (withSelf (sself11) []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_load_unlocked" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (sm7) (rt18) = .ok none (rt18)) →
    (isFunction (sm7) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (sm7) (withSelf (sself8) [.none, .none, .none]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call17) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_py__load_wp : w18g_Lib_importlib__bootstrap_py__load_spec := by
  unfold w18g_Lib_importlib__bootstrap_py__load_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___code : Code :=
{
  name := "__enter__"
  qualname := "_ImportLockContext.__enter__"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Acquire the import lock."]
  names := #["_imp", "acquire_lock"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_imp" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (g1 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_imp" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "acquire_lock" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___wp : w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___spec := by
  unfold w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___code : Code :=
{
  name := "__exit__"
  qualname := "_ImportLockContext.__exit__"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Release the import lock regardless of any raised exceptions."]
  names := #["_imp", "release_lock"]
  localsplusnames := #["self", "exc_type", "exc_value", "exc_traceback"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_imp" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (g1 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_imp" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "release_lock" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___wp : w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___spec := by
  unfold w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py__path_stat_code : Code :=
{
  name := "_path_stat"
  qualname := "_path_stat"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Stat the path.\n\nMade a separate function to make it easier to override in experiments\n(e.g. cache stat results).\n\n"]
  names := #["_os", "stat"]
  localsplusnames := #["path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py__path_stat_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py__path_stat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 a4 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py__path_stat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_os" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "stat" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [arg0]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py__path_stat_wp : w18g_Lib_importlib__bootstrap_external_py__path_stat_spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py__path_stat_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py__path_isabs_code : Code :=
{
  name := "_path_isabs"
  qualname := "_path_isabs"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Replacement for os.path.isabs."]
  names := #["startswith", "path_separators"]
  localsplusnames := #["path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py__path_isabs_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py__path_isabs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "startswith" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (arg0 m2 self3 g4 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py__path_isabs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "startswith" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "path_separators" r = .ok g4 { r with rt := rt5 }) →
    (methodParts (m2) (rt5) = .ok none (rt5)) →
    (isFunction (m2) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [g4]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py__path_isabs_wp : w18g_Lib_importlib__bootstrap_external_py__path_isabs_spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py__path_isabs_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_code : Code :=
{
  name := "_cache_bytecode"
  qualname := "SourceLoader._cache_bytecode"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Optional method which writes data (bytes) to a file path (a str).\n\nImplementing this method allows for the writing of bytecode files.\n\nThe source path is needed in order to correctly transfer permissions\n"]
  names := #["set_data"]
  localsplusnames := #["self", "source_path", "cache_path", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "set_data" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg2 arg3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "set_data" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg2, arg3]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_wp : w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___code : Code :=
{
  name := "__init__"
  qualname := "FileLoader.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Cache the module name and the path to the file found by the\nfinder."]
  names := #["name", "path"]
  localsplusnames := #["self", "fullname", "path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "path" (arg2) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___wp : w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_code (k_0 : Val) : Code :=
{
  name := "_cache_bytecode"
  qualname := "SourceFileLoader._cache_bytecode"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[k_0]
  names := #["_calc_mode", "set_data"]
  localsplusnames := #["self", "source_path", "bytecode_path", "data", "mode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_calc_mode" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt10 : Rt) (k_0 g1 arg1 call3 arg0 m6 self7 arg2 arg3 callkw9 : Val) (kw8 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_calc_mode" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "set_data" (rt4) = .ok (m6, self7) rt5) →
    (kwNames (k_0) (rt5) = .ok kw8 (rt5)) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg2, arg3, call3]) kw8 (rt5) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (callkw9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_wp : w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___code : Code :=
{
  name := "__init__"
  qualname := "ExtensionFileLoader.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["name", "path"]
  localsplusnames := #["self", "name", "path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "path" (arg2) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___wp : w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___code : Code :=
{
  name := "__init__"
  qualname := "NamespacePath.__init__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["_name", "_path", "tuple", "_get_parent_path", "_last_parent_path", "_epoch", "_last_epoch", "_path_finder"]
  localsplusnames := #["self", "name", "path", "path_finder"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt4 rt5 rt9 rt11 rt12 rt13 rt15 rt16 : Rt) (arg1 arg0 arg2 g3 m6 self7 call8 call10 a14 arg3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.setAttr ctx (arg0) "_name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_path" (arg2) (rt1) = .ok () rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (arg0) "_get_parent_path" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g3) (rt9) = .ok none (rt9)) →
    (isFunction (g3) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_last_parent_path" (call10) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_epoch" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_last_epoch" (a14) (rt13) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_path_finder" (arg3) (rt15) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___wp : w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___code : Code :=
{
  name := "__setitem__"
  qualname := "NamespacePath.__setitem__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_path"]
  localsplusnames := #["self", "index", "path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_path" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 : Rt) (arg2 arg0 a2 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_path" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setItem ctx (a2) (arg1) (arg2) (rt1) = .ok () rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___wp : w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___code : Code :=
{
  name := "__len__"
  qualname := "NamespacePath.__len__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["len", "_recalculate"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 : Rt) (g1 arg0 m4 self5 call6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "_recalculate" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___wp : w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_code : Code :=
{
  name := "append"
  qualname := "NamespacePath.append"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_path", "append"]
  localsplusnames := #["self", "item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_path" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_path" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "append" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_wp : w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___code : Code :=
{
  name := "__init__"
  qualname := "NamespaceLoader.__init__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["NamespacePath", "_path"]
  localsplusnames := #["self", "name", "path", "path_finder"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NamespacePath" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 : Rt) (g1 arg1 arg2 arg3 call3 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NamespacePath" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2, arg3]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_path" (call3) (rt4) = .ok () rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___wp : w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_code (k_1 : Val) : Code :=
{
  name := "get_resource_reader"
  qualname := "NamespaceLoader.get_resource_reader"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.int (0), k_1]
  names := #["importlib.readers", "NamespaceReader", "_path"]
  localsplusnames := #["self", "module", "NamespaceReader"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .IMPORT_NAME, arg := 2 }, { op := .IMPORT_FROM, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (k_1 mod1 impv3 arg0 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx (fr : Frame), om.importName ctx fr "importlib.readers" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "NamespaceReader" (rt2) = .ok impv3 rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_path" (rt4) = .error (.exc ev5) rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 11 } (ev5) (rt6))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 : Rt) (k_1 mod1 impv3 arg0 a6 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx (fr : Frame), om.importName ctx fr "importlib.readers" (k_1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    ((om.isLazyImport (mod1) : RM Bool) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.importFrom ctx (mod1) "NamespaceReader" (rt2) = .ok impv3 rt4) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_path" (rt4) = .ok a6 rt5) →
    (methodParts (impv3) (rt5) = .ok none (rt5)) →
    (isFunction (impv3) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (impv3) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_wp : w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_spec := by
  unfold w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_EntryPoint___init___code (k_0 : Val) : Code :=
{
  name := "__init__"
  qualname := "EntryPoint.__init__"
  flags := 150994947
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[k_0]
  names := #["vars", "update", "module"]
  localsplusnames := #["self", "name", "value", "group"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_EntryPoint___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint___init___code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "vars" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt10 rt11 : Rt) (k_0 g1 arg0 call3 m6 self7 arg1 arg2 arg3 callkw9 a12 : Val) (kw8 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint___init___code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "vars" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call3) "update" (rt4) = .ok (m6, self7) rt5) →
    (kwNames (k_0) (rt5) = .ok kw8 (rt5)) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1, arg2, arg3]) kw8 (rt5) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "module" (rt10) = .ok a12 rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_EntryPoint___init___wp : w18g_Lib_importlib_metadata___init___py_EntryPoint___init___spec := by
  unfold w18g_Lib_importlib_metadata___init___py_EntryPoint___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_EntryPoint__for_code (k_0 : Val) : Code :=
{
  name := "_for"
  qualname := "EntryPoint._for"
  flags := 150994947
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[k_0]
  names := #["vars", "update"]
  localsplusnames := #["self", "dist"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_EntryPoint__for_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint__for_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "vars" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt10 : Rt) (k_0 g1 arg0 call3 m6 self7 arg1 callkw9 : Val) (kw8 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint__for_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "vars" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call3) "update" (rt4) = .ok (m6, self7) rt5) →
    (kwNames (k_0) (rt5) = .ok kw8 (rt5)) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1]) kw8 (rt5) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (arg0) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_EntryPoint__for_wp : w18g_Lib_importlib_metadata___init___py_EntryPoint__for_spec := by
  unfold w18g_Lib_importlib_metadata___init___py_EntryPoint__for_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_EntryPoint__key_code : Code :=
{
  name := "_key"
  qualname := "EntryPoint._key"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["name", "value", "group"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_EntryPoint__key_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint__key_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "name" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 : Rt) (arg0 a2 a4 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint__key_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "name" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "value" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "group" (rt3) = .ok a6 rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.ref (rt5).heap.size) { { rt5 with heap := (rt5).heap.push (.tuple ([a2, a4, a6] : List Val).toArray) } with pyRecursionRemaining := ({ rt5 with heap := (rt5).heap.push (.tuple ([a2, a4, a6] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_EntryPoint__key_wp : w18g_Lib_importlib_metadata___init___py_EntryPoint__key_spec := by
  unfold w18g_Lib_importlib_metadata___init___py_EntryPoint__key_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___code : Code :=
{
  name := "__hash__"
  qualname := "EntryPoint.__hash__"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["hash", "_key"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hash" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 : Rt) (g1 arg0 m4 self5 call6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hash" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "_key" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___wp : w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___spec := by
  unfold w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_code : Code :=
{
  name := "read_binary"
  qualname := "PackagePath.read_binary"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["locate", "read_bytes"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "locate" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (arg0 m2 self3 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "locate" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call4) "read_bytes" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_wp : w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_spec := by
  unfold w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_PackagePath_locate_code : Code :=
{
  name := "locate"
  qualname := "PackagePath.locate"
  flags := 218103811
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return a path-like object for this path"]
  names := #["dist", "locate_file"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_PackagePath_locate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_PackagePath_locate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "dist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_PackagePath_locate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "dist" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "locate_file" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_PackagePath_locate_wp : w18g_Lib_importlib_metadata___init___py_PackagePath_locate_spec := by
  unfold w18g_Lib_importlib_metadata___init___py_PackagePath_locate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_code : Code :=
{
  name := "_normalized_name"
  qualname := "Distribution._normalized_name"
  flags := 218103811
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return a normalized version of the name."]
  names := #["Prepared", "normalize", "name"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Prepared" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 : Rt) (g1 m4 self5 arg0 a7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Prepared" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "normalize" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_wp : w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_spec := by
  unfold w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_code : Code :=
{
  name := "_deps_from_requires_text"
  qualname := "Distribution._deps_from_requires_text"
  flags := 150994947
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["_convert_egg_info_reqs_to_simple_reqs", "Sectioned", "read"]
  localsplusnames := #["cls", "source"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_convert_egg_info_reqs_to_simple_reqs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt12 : Rt) (arg0 m2 self3 g4 m7 self8 arg1 call9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_convert_egg_info_reqs_to_simple_reqs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "Sectioned" r = .ok g4 { r with rt := rt5 }) →
    (∀ ctx, om.getMethod ctx (g4) "read" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (methodParts (m2) (rt10) = .ok none (rt10)) →
    (isFunction (m2) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_wp : w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_spec := by
  unfold w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w18g-Lib-imaplib-py-IMAP4-response"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.response"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=910f27bc070f0adb)."
    source := "Lib/imaplib.py:IMAP4.response"
    status := .proven
    prop := ``w18g_Lib_imaplib_py_IMAP4_response_spec
    thm := some ``w18g_Lib_imaplib_py_IMAP4_response_wp },
  { id := "bytecode-wp-w18g-Lib-imaplib-py-IMAP4-stream-read"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4_stream.read"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=ea85e6e55b5078ed)."
    source := "Lib/imaplib.py:IMAP4_stream.read"
    status := .proven
    prop := ``w18g_Lib_imaplib_py_IMAP4_stream_read_spec
    thm := some ``w18g_Lib_imaplib_py_IMAP4_stream_read_wp },
  { id := "bytecode-wp-w18g-Lib-imaplib-py-IMAP4-stream-readline"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4_stream.readline"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4214e3ae64a6f77e)."
    source := "Lib/imaplib.py:IMAP4_stream.readline"
    status := .proven
    prop := ``w18g_Lib_imaplib_py_IMAP4_stream_readline_spec
    thm := some ``w18g_Lib_imaplib_py_IMAP4_stream_readline_wp },
  { id := "bytecode-wp-w18g-Lib-imaplib-py-IMAP4-stream-send"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4_stream.send"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=30ff86a72cd4b941)."
    source := "Lib/imaplib.py:IMAP4_stream.send"
    status := .proven
    prop := ``w18g_Lib_imaplib_py_IMAP4_stream_send_spec
    thm := some ``w18g_Lib_imaplib_py_IMAP4_stream_send_wp },
  { id := "bytecode-wp-w18g-Lib-imaplib-py-IMAP4-stream-shutdown"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4_stream.shutdown"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 2 paths, sha256=a68d3fe4f8f35f98)."
    source := "Lib/imaplib.py:IMAP4_stream.shutdown"
    status := .proven
    prop := ``w18g_Lib_imaplib_py_IMAP4_stream_shutdown_spec
    thm := some ``w18g_Lib_imaplib_py_IMAP4_stream_shutdown_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-py--new-module"
    pyFile := "Lib/importlib/_bootstrap.py"
    pyFns := ["_new_module"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=3440161935ff3e25)."
    source := "Lib/importlib/_bootstrap.py:_new_module"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_py__new_module_spec
    thm := some ``w18g_Lib_importlib__bootstrap_py__new_module_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-py--ModuleLock-locked"
    pyFile := "Lib/importlib/_bootstrap.py"
    pyFns := ["_ModuleLock.locked"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/importlib/_bootstrap.py:_ModuleLock.locked"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_spec
    thm := some ``w18g_Lib_importlib__bootstrap_py__ModuleLock_locked_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-py--load"
    pyFile := "Lib/importlib/_bootstrap.py"
    pyFns := ["_load"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=308f81e9c116ae36)."
    source := "Lib/importlib/_bootstrap.py:_load"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_py__load_spec
    thm := some ``w18g_Lib_importlib__bootstrap_py__load_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-py--ImportLockContext---enter--"
    pyFile := "Lib/importlib/_bootstrap.py"
    pyFns := ["_ImportLockContext.__enter__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=705eb7b830517f0d)."
    source := "Lib/importlib/_bootstrap.py:_ImportLockContext.__enter__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___spec
    thm := some ``w18g_Lib_importlib__bootstrap_py__ImportLockContext___enter___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-py--ImportLockContext---exit--"
    pyFile := "Lib/importlib/_bootstrap.py"
    pyFns := ["_ImportLockContext.__exit__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=705eb7b830517f0d)."
    source := "Lib/importlib/_bootstrap.py:_ImportLockContext.__exit__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___spec
    thm := some ``w18g_Lib_importlib__bootstrap_py__ImportLockContext___exit___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py--path-stat"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["_path_stat"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c27e299f6033d8fc)."
    source := "Lib/importlib/_bootstrap_external.py:_path_stat"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py__path_stat_spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py__path_stat_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py--path-isabs"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["_path_isabs"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=02c82bb1ff50a687)."
    source := "Lib/importlib/_bootstrap_external.py:_path_isabs"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py__path_isabs_spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py__path_isabs_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-SourceLoader--cache-bytecode"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["SourceLoader._cache_bytecode"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=9404287a9b763481)."
    source := "Lib/importlib/_bootstrap_external.py:SourceLoader._cache_bytecode"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_SourceLoader__cache_bytecode_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-FileLoader---init--"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["FileLoader.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7f893144c6de6ce7)."
    source := "Lib/importlib/_bootstrap_external.py:FileLoader.__init__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_FileLoader___init___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-SourceFileLoader--cache-bytecode"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["SourceFileLoader._cache_bytecode"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=af23d3bf45518720)."
    source := "Lib/importlib/_bootstrap_external.py:SourceFileLoader._cache_bytecode"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_SourceFileLoader__cache_bytecode_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-ExtensionFileLoader---init--"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["ExtensionFileLoader.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7f893144c6de6ce7)."
    source := "Lib/importlib/_bootstrap_external.py:ExtensionFileLoader.__init__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_ExtensionFileLoader___init___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-NamespacePath---init--"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["NamespacePath.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 2 paths, sha256=bbcfe5f8b94fdb1c)."
    source := "Lib/importlib/_bootstrap_external.py:NamespacePath.__init__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath___init___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-NamespacePath---setitem--"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["NamespacePath.__setitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=3180ab008a99ea1c)."
    source := "Lib/importlib/_bootstrap_external.py:NamespacePath.__setitem__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath___setitem___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-NamespacePath---len--"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["NamespacePath.__len__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7196f1f571785e50)."
    source := "Lib/importlib/_bootstrap_external.py:NamespacePath.__len__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath___len___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-NamespacePath-append"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["NamespacePath.append"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0a79680814c1355f)."
    source := "Lib/importlib/_bootstrap_external.py:NamespacePath.append"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_NamespacePath_append_wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-NamespaceLoader---init--"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["NamespaceLoader.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4a94db556a2c4745)."
    source := "Lib/importlib/_bootstrap_external.py:NamespaceLoader.__init__"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader___init___wp },
  { id := "bytecode-wp-w18g-Lib-importlib--bootstrap-external-py-NamespaceLoader-get-resource-reader"
    pyFile := "Lib/importlib/_bootstrap_external.py"
    pyFns := ["NamespaceLoader.get_resource_reader"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=bb7a414c39147392)."
    source := "Lib/importlib/_bootstrap_external.py:NamespaceLoader.get_resource_reader"
    status := .proven
    prop := ``w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_spec
    thm := some ``w18g_Lib_importlib__bootstrap_external_py_NamespaceLoader_get_resource_reader_wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-EntryPoint---init--"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoint.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a4e55f9307cac897)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoint.__init__"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_EntryPoint___init___spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_EntryPoint___init___wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-EntryPoint--for"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoint._for"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8988bf17031b168c)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoint._for"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_EntryPoint__for_spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_EntryPoint__for_wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-EntryPoint--key"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoint._key"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=428575abf965134b)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoint._key"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_EntryPoint__key_spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_EntryPoint__key_wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-EntryPoint---hash--"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["EntryPoint.__hash__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7196f1f571785e50)."
    source := "Lib/importlib/metadata/__init__.py:EntryPoint.__hash__"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_EntryPoint___hash___wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-PackagePath-read-binary"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["PackagePath.read_binary"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=b953560d73d7d9c6)."
    source := "Lib/importlib/metadata/__init__.py:PackagePath.read_binary"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_PackagePath_read_binary_wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-PackagePath-locate"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["PackagePath.locate"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=925cbfffd5fe8640)."
    source := "Lib/importlib/metadata/__init__.py:PackagePath.locate"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_PackagePath_locate_spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_PackagePath_locate_wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-Distribution--normalized-name"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["Distribution._normalized_name"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=75c785298b9574ee)."
    source := "Lib/importlib/metadata/__init__.py:Distribution._normalized_name"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_Distribution__normalized_name_wp },
  { id := "bytecode-wp-w18g-Lib-importlib-metadata---init---py-Distribution--deps-from-requires-text"
    pyFile := "Lib/importlib/metadata/__init__.py"
    pyFns := ["Distribution._deps_from_requires_text"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=80605acc08ba29cb)."
    source := "Lib/importlib/metadata/__init__.py:Distribution._deps_from_requires_text"
    status := .proven
    prop := ``w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_spec
    thm := some ``w18g_Lib_importlib_metadata___init___py_Distribution__deps_from_requires_text_wp }
]

end PyLean.Bytecode.Wave18g
