import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 11 (Wave11g): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave11g

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w11g_Lib_imaplib_py_IMAP4_fetch_code : Code :=
{
  name := "fetch"
  qualname := "IMAP4.fetch"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Fetch (parts of) messages.\n\n(typ, [data, ...]) = <instance>.fetch(message_set, message_parts)\n\n'message_parts' should be a string of selected parts\nenclosed in parentheses, eg: \"(UID BODY[TEXT])\".\n\n'data' are tuples of message part envelope and data.\n", .str "FETCH"]
  names := #["_simple_command", "_sequence_set", "_fetch_parts", "_untagged_response"]
  localsplusnames := #["self", "message_set", "message_parts", "name", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_fetch_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_fetch_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt9 rt13 rt15 rt18 rt19 rt23 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 m10 self11 arg2 call12 call14 u16 u17 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_fetch_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_sequence_set" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_fetch_parts" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m2) (rt13) = .ok none (rt13)) →
    (isFunction (m2) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "FETCH", call7, call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call14) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [u16, u17, .str "FETCH"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_fetch_wp : w11g_Lib_imaplib_py_IMAP4_fetch_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_fetch_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_getacl_code : Code :=
{
  name := "getacl"
  qualname := "IMAP4.getacl"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get the ACLs for a mailbox.\n\n(typ, [data]) = <instance>.getacl(mailbox)\n", .str "GETACL", .str "ACL"]
  names := #["_simple_command", "_astring", "_untagged_response"]
  localsplusnames := #["self", "mailbox", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_getacl_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_getacl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 rt13 rt14 rt18 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 call9 u11 u12 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_getacl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "GETACL", call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call9) 2 none : RM (List Val)) (rt10) = .ok [u11, u12] rt13) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [u11, u12, .str "ACL"]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_getacl_wp : w11g_Lib_imaplib_py_IMAP4_getacl_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_getacl_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_getannotation_code : Code :=
{
  name := "getannotation"
  qualname := "IMAP4.getannotation"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "(typ, [data]) = <instance>.getannotation(mailbox, entry, attribute)\nRetrieve ANNOTATIONs.", .str "GETANNOTATION", .str "ANNOTATION"]
  names := #["_simple_command", "_astring", "_untagged_response"]
  localsplusnames := #["self", "mailbox", "entry", "attribute", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_getannotation_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_getannotation_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 rt13 rt14 rt18 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 arg2 arg3 call9 u11 u12 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_getannotation_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "GETANNOTATION", call7, arg2, arg3]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call9) 2 none : RM (List Val)) (rt10) = .ok [u11, u12] rt13) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [u11, u12, .str "ANNOTATION"]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_getannotation_wp : w11g_Lib_imaplib_py_IMAP4_getannotation_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_getannotation_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_getquota_code : Code :=
{
  name := "getquota"
  qualname := "IMAP4.getquota"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get the quota root's resource usage and limits.\n\nPart of the IMAP4 QUOTA extension defined in rfc2087.\n\n(typ, [data]) = <instance>.getquota(root)\n", .str "GETQUOTA", .str "QUOTA"]
  names := #["_simple_command", "_astring", "_untagged_response"]
  localsplusnames := #["self", "root", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_getquota_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_getquota_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 rt13 rt14 rt18 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 call9 u11 u12 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_getquota_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "GETQUOTA", call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call9) 2 none : RM (List Val)) (rt10) = .ok [u11, u12] rt13) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [u11, u12, .str "QUOTA"]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_getquota_wp : w11g_Lib_imaplib_py_IMAP4_getquota_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_getquota_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_list_code : Code :=
{
  name := "list"
  qualname := "IMAP4.list"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "List mailbox names in directory matching pattern.\n\n(typ, [data]) = <instance>.list(directory='', pattern='*')\n\n'data' is list of LIST responses.\n", .str "LIST"]
  names := #["_simple_command", "_astring", "_list_mailbox", "_untagged_response"]
  localsplusnames := #["self", "directory", "pattern", "name", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_list_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_list_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt9 rt13 rt15 rt18 rt19 rt23 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 m10 self11 arg2 call12 call14 u16 u17 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_list_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_list_mailbox" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m2) (rt13) = .ok none (rt13)) →
    (isFunction (m2) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "LIST", call7, call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call14) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [u16, u17, .str "LIST"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_list_wp : w11g_Lib_imaplib_py_IMAP4_list_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_list_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_login_code : Code :=
{
  name := "login"
  qualname := "IMAP4.login"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Identify client using plaintext password.\n\n(typ, [data]) = <instance>.login(user, password)\n\nNB: 'password' will be quoted.\n", .str "LOGIN", .str "OK", .str "UTF-8", .str "replace", .str "AUTH"]
  names := #["_simple_command", "_astring", "_quote", "error", "decode", "state", "_refresh_capabilities"]
  localsplusnames := #["self", "user", "password", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_login_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_login_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w11g_Lib_imaplib_py_IMAP4_login_wp : w11g_Lib_imaplib_py_IMAP4_login_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_login_spec
  intros
  bytecode_wp

def w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_code : Code :=
{
  name := "_CRAM_MD5_AUTH"
  qualname := "IMAP4._CRAM_MD5_AUTH"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Authobject to use with CRAM-MD5 authentication. ", .str "utf-8", .str "md5", .str "CRAM-MD5 authentication is not supported", .str " "]
  names := #["hmac", "isinstance", "password", "str", "encode", "HMAC", "ValueError", "error", "user", "hexdigest"]
  localsplusnames := #["self", "challenge", "hmac", "password", "authcode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 15, 18, 66, 0, 0, 194, 0, 29, 66, 29, 3]
}

def w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (mod1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "hmac" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "isinstance" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 6 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt15 rt19 rt20 rt24 rt25 rt28 rt29 rt33 rt35 : Rt) (mod1 g3 arg0 a6 g7 call9 a14 m16 self17 call18 m21 self22 arg1 call23 a26 fmt27 m30 self31 call32 fmt34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx (fr : Frame), om.importName ctx fr "hmac" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (arg0) "password" (rt4) = .ok a6 rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g3) (rt8) = .ok none (rt8)) →
    (isFunction (g3) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [a6, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "password" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "encode" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [.str "utf-8"]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "HMAC" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [call18, arg1, .str "md5"]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "user" (rt24) = .ok a26 rt25) →
    (∀ sv, (a26) ≠ .str sv) →
    (∀ ctx, om.format ctx (a26) .null (rt25) = .ok fmt27 rt28) →
    (∀ ctx, om.getMethod ctx (call23) "hexdigest" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ sv, (call32) ≠ .str sv) →
    (∀ ctx, om.format ctx (call32) .null (rt33) = .ok fmt34 rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.str (String.join (([fmt27, Val.str " ", fmt34] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt15 rt19 rt20 rt23 rt24 rt28 rt30 : Rt) (mod1 g3 arg0 a6 g7 call9 a14 m16 self17 arg1 call18 a21 fmt22 m25 self26 call27 fmt29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx (fr : Frame), om.importName ctx fr "hmac" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (arg0) "password" (rt4) = .ok a6 rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g3) (rt8) = .ok none (rt8)) →
    (isFunction (g3) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [a6, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "password" (rt12) = .ok a14 rt13) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "HMAC" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [a14, arg1, .str "md5"]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "user" (rt19) = .ok a21 rt20) →
    (∀ sv, (a21) ≠ .str sv) →
    (∀ ctx, om.format ctx (a21) .null (rt20) = .ok fmt22 rt23) →
    (∀ ctx, om.getMethod ctx (call18) "hexdigest" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ sv, (call27) ≠ .str sv) →
    (∀ ctx, om.format ctx (call27) .null (rt28) = .ok fmt29 rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.str (String.join (([fmt22, Val.str " ", fmt29] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_wp : w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_lsub_code : Code :=
{
  name := "lsub"
  qualname := "IMAP4.lsub"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "List 'subscribed' mailbox names in directory matching pattern.\n\n(typ, [data, ...]) = <instance>.lsub(directory='', pattern='*')\n\n'data' are tuples of message part envelope and data.\n", .str "LSUB"]
  names := #["_simple_command", "_astring", "_list_mailbox", "_untagged_response"]
  localsplusnames := #["self", "directory", "pattern", "name", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_lsub_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_lsub_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt9 rt13 rt15 rt18 rt19 rt23 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 m10 self11 arg2 call12 call14 u16 u17 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_lsub_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_list_mailbox" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m2) (rt13) = .ok none (rt13)) →
    (isFunction (m2) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "LSUB", call7, call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call14) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [u16, u17, .str "LSUB"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_lsub_wp : w11g_Lib_imaplib_py_IMAP4_lsub_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_lsub_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_myrights_code : Code :=
{
  name := "myrights"
  qualname := "IMAP4.myrights"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Show my ACLs for a mailbox (i.e. the rights that I have on mailbox).\n\n(typ, [data]) = <instance>.myrights(mailbox)\n", .str "MYRIGHTS"]
  names := #["_simple_command", "_astring", "_untagged_response"]
  localsplusnames := #["self", "mailbox", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_myrights_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_myrights_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 rt13 rt14 rt18 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 call9 u11 u12 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_myrights_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "MYRIGHTS", call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call9) 2 none : RM (List Val)) (rt10) = .ok [u11, u12] rt13) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [u11, u12, .str "MYRIGHTS"]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_myrights_wp : w11g_Lib_imaplib_py_IMAP4_myrights_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_myrights_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_namespace_code : Code :=
{
  name := "namespace"
  qualname := "IMAP4.namespace"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Returns IMAP namespaces ala rfc2342\n\n(typ, [data, ...]) = <instance>.namespace()\n", .str "NAMESPACE"]
  names := #["_simple_command", "_untagged_response"]
  localsplusnames := #["self", "name", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_namespace_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_namespace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt13 : Rt) (arg0 m2 self3 call4 u6 u7 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_namespace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "NAMESPACE"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call4) 2 none : RM (List Val)) (rt5) = .ok [u6, u7] rt8) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [u6, u7, .str "NAMESPACE"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_namespace_wp : w11g_Lib_imaplib_py_IMAP4_namespace_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_namespace_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_noop_code : Code :=
{
  name := "noop"
  qualname := "IMAP4.noop"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Send NOOP command.\n\n(typ, [data]) = <instance>.noop()\n", .str "NOOP"]
  names := #["debug", "_dump_ur", "untagged_responses", "_simple_command"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 3 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_noop_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_noop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "debug" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w11g_Lib_imaplib_py_IMAP4_noop_wp : w11g_Lib_imaplib_py_IMAP4_noop_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_noop_spec
  intros
  bytecode_wp

def w11g_Lib_imaplib_py_IMAP4_partial_code : Code :=
{
  name := "partial"
  qualname := "IMAP4.partial"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Fetch truncated part of a message.\n\n(typ, [data, ...]) = <instance>.partial(message_num, message_part, start, length)\n\n'data' is tuple of message part envelope and data.\n", .str "PARTIAL", .str "FETCH"]
  names := #["_simple_command", "_untagged_response"]
  localsplusnames := #["self", "message_num", "message_part", "start", "length", "name", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 81 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 103 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 103 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_partial_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_partial_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt13 : Rt) (arg0 m2 self3 arg1 arg2 arg3 arg4 call4 u6 u7 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_partial_code) →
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
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "PARTIAL", arg1, arg2, arg3, arg4]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call4) 2 none : RM (List Val)) (rt5) = .ok [u6, u7] rt8) →
    (6 < f.fast.size) →
    (7 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [u6, u7, .str "FETCH"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_partial_wp : w11g_Lib_imaplib_py_IMAP4_partial_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_partial_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_proxyauth_code : Code :=
{
  name := "proxyauth"
  qualname := "IMAP4.proxyauth"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Assume authentication as \"user\".\n\nAllows an authorised administrator to proxy into any user's\nmailbox.\n\n(typ, [data]) = <instance>.proxyauth(user)\n", .str "PROXYAUTH"]
  names := #["_simple_command", "_astring"]
  localsplusnames := #["self", "user", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_proxyauth_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_proxyauth_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_proxyauth_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "PROXYAUTH", call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_proxyauth_wp : w11g_Lib_imaplib_py_IMAP4_proxyauth_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_proxyauth_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_rename_code : Code :=
{
  name := "rename"
  qualname := "IMAP4.rename"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Rename old mailbox name to new.\n\n(typ, [data]) = <instance>.rename(oldmailbox, newmailbox)\n", .str "RENAME"]
  names := #["_simple_command", "_astring"]
  localsplusnames := #["self", "oldmailbox", "newmailbox"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_rename_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_rename_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt9 rt13 rt15 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 m10 self11 arg2 call12 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_rename_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m2) (rt13) = .ok none (rt13)) →
    (isFunction (m2) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "RENAME", call7, call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_rename_wp : w11g_Lib_imaplib_py_IMAP4_rename_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_rename_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_setacl_code : Code :=
{
  name := "setacl"
  qualname := "IMAP4.setacl"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Set a mailbox acl.\n\n(typ, [data]) = <instance>.setacl(mailbox, who, what)\n", .str "SETACL"]
  names := #["_simple_command", "_astring"]
  localsplusnames := #["self", "mailbox", "who", "what"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_setacl_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_setacl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt9 rt13 rt14 rt18 rt20 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 m10 self11 arg2 call12 m15 self16 arg3 call17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_setacl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg3]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (m2) (rt18) = .ok none (rt18)) →
    (isFunction (m2) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "SETACL", call7, call12, call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_setacl_wp : w11g_Lib_imaplib_py_IMAP4_setacl_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_setacl_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_setquota_code : Code :=
{
  name := "setquota"
  qualname := "IMAP4.setquota"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Set the quota root's resource limits.\n\n(typ, [data]) = <instance>.setquota(root, limits)\n", .str "SETQUOTA", .str "QUOTA"]
  names := #["_simple_command", "_astring", "_set_quote", "_untagged_response"]
  localsplusnames := #["self", "root", "limits", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_setquota_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_setquota_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt9 rt13 rt15 rt18 rt19 rt23 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 m10 self11 arg2 call12 call14 u16 u17 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_setquota_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_quote" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m2) (rt13) = .ok none (rt13)) →
    (isFunction (m2) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "SETQUOTA", call7, call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call14) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [u16, u17, .str "QUOTA"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_setquota_wp : w11g_Lib_imaplib_py_IMAP4_setquota_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_setquota_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_status_code : Code :=
{
  name := "status"
  qualname := "IMAP4.status"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Request named status conditions for mailbox.\n\n(typ, [data]) = <instance>.status(mailbox, names)\n", .str "STATUS"]
  names := #["_simple_command", "_astring", "_set_quote", "_untagged_response"]
  localsplusnames := #["self", "mailbox", "names", "name", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_status_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_status_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt9 rt13 rt15 rt18 rt19 rt23 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 m10 self11 arg2 call12 call14 u16 u17 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_status_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_set_quote" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m2) (rt13) = .ok none (rt13)) →
    (isFunction (m2) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "STATUS", call7, call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call14) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [u16, u17, .str "STATUS"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_status_wp : w11g_Lib_imaplib_py_IMAP4_status_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_status_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_store_code : Code :=
{
  name := "store"
  qualname := "IMAP4.store"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Alters flag dispositions for messages in mailbox.\n\n(typ, [data]) = <instance>.store(message_set, command, flags)\n", .str "STORE", .str "FETCH"]
  names := #["_set_quote", "_simple_command", "_sequence_set", "_untagged_response"]
  localsplusnames := #["self", "message_set", "command", "flags", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_store_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_store_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_quote" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt9 rt13 rt15 rt18 rt19 rt23 : Rt) (arg0 m2 self3 arg3 call4 m7 self8 m10 self11 arg1 call12 arg2 call14 u16 u17 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_store_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "_set_quote" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg3]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" (rt5) = .ok (m7, self8) rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "_sequence_set" (rt6) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg1]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m7) (rt13) = .ok none (rt13)) →
    (isFunction (m7) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [.str "STORE", call12, arg2, call4]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call14) 2 none : RM (List Val)) (rt15) = .ok [u16, u17] rt18) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_untagged_response" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [u16, u17, .str "FETCH"]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_store_wp : w11g_Lib_imaplib_py_IMAP4_store_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_store_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_subscribe_code : Code :=
{
  name := "subscribe"
  qualname := "IMAP4.subscribe"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Subscribe to new mailbox.\n\n(typ, [data]) = <instance>.subscribe(mailbox)\n", .str "SUBSCRIBE"]
  names := #["_simple_command", "_astring"]
  localsplusnames := #["self", "mailbox"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_subscribe_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_subscribe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_subscribe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "SUBSCRIBE", call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_subscribe_wp : w11g_Lib_imaplib_py_IMAP4_subscribe_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_subscribe_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4_unsubscribe_code : Code :=
{
  name := "unsubscribe"
  qualname := "IMAP4.unsubscribe"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Unsubscribe from old mailbox.\n\n(typ, [data]) = <instance>.unsubscribe(mailbox)\n", .str "UNSUBSCRIBE"]
  names := #["_simple_command", "_astring"]
  localsplusnames := #["self", "mailbox"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4_unsubscribe_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_unsubscribe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 : Rt) (arg0 m2 self3 m5 self6 arg1 call7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4_unsubscribe_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_simple_command" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "_astring" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "UNSUBSCRIBE", call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4_unsubscribe_wp : w11g_Lib_imaplib_py_IMAP4_unsubscribe_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4_unsubscribe_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__append_untagged_code : Code :=
{
  name := "_append_untagged"
  qualname := "IMAP4._append_untagged"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.none, .bytes [], .str "idle: queue untagged ", .str " ", .str "untagged_responses[", .str "] ", .str " += [\"", .str "\"]"]
  names := #["_idle_capture", "_idle_responses", "isinstance", "bytes", "append", "debug", "_mesg", "untagged_responses", "len", "get"]
  localsplusnames := #["self", "typ", "dat", "response", "ur"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 204 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_LIST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 59 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .BUILD_STRING, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 65 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 65 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__append_untagged_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__append_untagged_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_idle_capture" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__append_untagged_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_idle_capture" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2)))

theorem w11g_Lib_imaplib_py_IMAP4__append_untagged_wp : w11g_Lib_imaplib_py_IMAP4__append_untagged_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__append_untagged_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__check_bye_code : Code :=
{
  name := "_check_bye"
  qualname := "IMAP4._check_bye"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "BYE", .str "replace"]
  names := #["untagged_responses", "get", "abort", "decode", "_encoding"]
  localsplusnames := #["self", "bye"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__check_bye_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__check_bye_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "untagged_responses" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt10 rt14 rt15 rt18 rt21 rt23 rt25 : Rt) (arg0 a2 m4 self5 call6 m11 self12 res13 m16 self17 a19 call20 call22 ev24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__check_bye_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "untagged_responses" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "BYE"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getMethod ctx (arg0) "abort" (rt9) = .ok (m11, self12) rt10) →
    (∀ ctx, om.binaryOp ctx 26 (call6) (.int (-1)) (rt10) = .ok res13 rt14) →
    (∀ ctx, om.getMethod ctx (res13) "decode" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "_encoding" (rt15) = .ok a19 rt18) →
    (methodParts (m16) (rt18) = .ok none (rt18)) →
    (isFunction (m16) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [a19, .str "replace"]) [] (rt18) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (methodParts (m11) (rt21) = .ok none (rt21)) →
    (isFunction (m11) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [call20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call22) (Val.null) (rt23) = .error (.exc ev24) rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .error (.exc (ev24)) (excFinalRt P { f with instrPtr := 86 } (ev24) (rt25))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__check_bye_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "untagged_responses" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "BYE"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4__check_bye_wp : w11g_Lib_imaplib_py_IMAP4__check_bye_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__check_bye_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__command_complete_code (k_1 : Val) : Code :=
{
  name := "_command_complete"
  qualname := "IMAP4._command_complete"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "LOGOUT", k_1, .str "command: ", .str " => ", .str "BAD", .str " command error: ", .str " "]
  names := #["_check_bye", "_get_tagged_response", "abort", "error"]
  localsplusnames := #["self", "name", "tag", "logout", "typ", "data", "val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST, arg := 6 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 6 }, { op := .DELETE_FAST, arg := 6 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST, arg := 6 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 6 }, { op := .DELETE_FAST, arg := 6 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[160, 20, 65, 50, 0, 193, 50, 17, 67, 14, 3, 194, 3, 25, 66, 28, 3, 194, 28, 20, 67, 14, 3, 194, 48, 25, 67, 9, 3, 195, 9, 5, 67, 14, 3]
}

def w11g_Lib_imaplib_py_IMAP4__command_complete_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__command_complete_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, evalCompareOp om ctx 72 (arg1) (.str "LOGOUT") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w11g_Lib_imaplib_py_IMAP4__command_complete_wp : w11g_Lib_imaplib_py_IMAP4__command_complete_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__command_complete_spec
  intros
  bytecode_wp

def w11g_Lib_imaplib_py_IMAP4__get_capabilities_code : Code :=
{
  name := "_get_capabilities"
  qualname := "IMAP4._get_capabilities"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, .str "no CAPABILITY response from server"]
  names := #["capability", "error", "str", "_encoding", "upper", "tuple", "split", "capabilities"]
  localsplusnames := #["self", "typ", "dat"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__get_capabilities_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__get_capabilities_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "capability" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w11g_Lib_imaplib_py_IMAP4__get_capabilities_wp : w11g_Lib_imaplib_py_IMAP4__get_capabilities_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__get_capabilities_spec
  intros
  bytecode_wp

def w11g_Lib_imaplib_py_IMAP4__get_line_code : Code :=
{
  name := "_get_line"
  qualname := "IMAP4._get_line"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "socket error: EOF", .bytes [13, 10], .str "socket error: unterminated line: %r", .str "< %r", .int (-2)]
  names := #["readline", "abort", "endswith", "debug", "_mesg", "_log"]
  localsplusnames := #["self", "line"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_CONST, arg := 4 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 4 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__get_line_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__get_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "readline" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 rt14 : Rt) (arg0 m2 self3 call4 m9 self10 call11 ev13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__get_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "readline" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "abort" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "socket error: EOF"]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call11) (Val.null) (rt12) = .error (.exc ev13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .error (.exc (ev13)) (excFinalRt P { f with instrPtr := 42 } (ev13) (rt14))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 rt14 rt15 rt19 rt21 rt23 : Rt) (arg0 m2 self3 call4 m9 self10 call11 m16 self17 res18 call20 ev22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__get_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "readline" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    (∀ ctx, om.getMethod ctx (call4) "endswith" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.bytes [13, 10]]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "abort" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.binaryOp ctx 6 (.str "socket error: unterminated line: %r") (call4) (rt15) = .ok res18 rt19) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [res18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call20) (Val.null) (rt21) = .error (.exc ev22) rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .error (.exc (ev22)) (excFinalRt P { f with instrPtr := 89 } (ev22) (rt23)))

theorem w11g_Lib_imaplib_py_IMAP4__get_line_wp : w11g_Lib_imaplib_py_IMAP4__get_line_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__get_line_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__match_code : Code :=
{
  name := "_match"
  qualname := "IMAP4._match"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.bool true, .str "\tmatched ", .str " => "]
  names := #["match", "mo", "debug", "_mesg", "pattern", "groups"]
  localsplusnames := #["self", "cre", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 77 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IS_OP, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__match_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__match_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "match" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt7 rt9 : Rt) (arg1 m2 self3 arg2 call4 arg0 a8 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__match_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg1) "match" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "mo" (call4) (rt5) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "mo" (rt6) = .ok a8 rt7) →
    (a8 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "mo" (rt7) = .ok a10 rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.bool (((if pyIs (rt9) (a10) (.none) then 1 else 0) ^^^ 1) != 0)) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4__match_wp : w11g_Lib_imaplib_py_IMAP4__match_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__match_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__new_tag_code : Code :=
{
  name := "_new_tag"
  qualname := "IMAP4._new_tag"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.int (1)]
  names := #["tagpre", "bytes", "str", "tagnum", "_encoding", "tagged_commands"]
  localsplusnames := #["self", "tag"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__new_tag_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__new_tag_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tagpre" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt10 rt11 rt14 rt16 rt17 rt20 rt21 rt22 rt24 : Rt) (arg0 a2 g3 g5 a8 call9 a12 call13 res15 a18 res19 a23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__new_tag_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tagpre" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "bytes" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "str" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tagnum" (rt6) = .ok a8 rt7) →
    (methodParts (g5) (rt7) = .ok none (rt7)) →
    (isFunction (g5) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [a8]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_encoding" (rt10) = .ok a12 rt11) →
    (methodParts (g3) (rt11) = .ok none (rt11)) →
    (isFunction (g3) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [call9, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (a2) (call13) (rt14) = .ok res15 rt16) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "tagnum" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.binaryOp ctx 0 (a18) (Val.int 1) (rt17) = .ok res19 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "tagnum" (res19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "tagged_commands" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.setItem ctx (a23) (res15) (.none) (rt22) = .ok () rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (res15) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4__new_tag_wp : w11g_Lib_imaplib_py_IMAP4__new_tag_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__new_tag_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__set_quote_code : Code :=
{
  name := "_set_quote"
  qualname := "IMAP4._set_quote"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (0), .str "(", .str ")"]
  names := #[]
  localsplusnames := #["self", "arg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__set_quote_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__set_quote_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (arg1 res3 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__set_quote_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.binaryOp ctx 0 (.str "(") (arg1) (rt2) = .ok res3 rt4) →
    (∀ ctx, om.binaryOp ctx 0 (res3) (.str ")") (rt4) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4__set_quote_wp : w11g_Lib_imaplib_py_IMAP4__set_quote_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__set_quote_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__quote_code : Code :=
{
  name := "_quote"
  qualname := "IMAP4._quote"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bytes [92], .bytes [92, 92], .bytes [34], .bytes [92, 34]]
  names := #["isinstance", "str", "bytes", "_encoding", "replace"]
  localsplusnames := #["self", "arg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__quote_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__quote_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt15 rt19 rt20 rt24 rt26 rt28 : Rt) (g1 arg1 g3 call5 g9 arg0 a12 call13 m16 self17 call18 m21 self22 call23 res25 res27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__quote_code) →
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
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "bytes" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_encoding" (rt10) = .ok a12 rt11) →
    (methodParts (g9) (rt11) = .ok none (rt11)) →
    (isFunction (g9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call13) "replace" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [.bytes [92], .bytes [92, 92]]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call18) "replace" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [.bytes [34], .bytes [92, 34]]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (.bytes [34]) (call23) (rt24) = .ok res25 rt26) →
    (∀ ctx, om.binaryOp ctx 0 (res25) (.bytes [34]) (rt26) = .ok res27 rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (res27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt14 rt18 rt20 rt22 : Rt) (g1 arg1 g3 call5 m10 self11 call12 m15 self16 call17 res19 res21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__quote_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getMethod ctx (arg1) "replace" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.bytes [92], .bytes [92, 92]]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call12) "replace" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.bytes [34], .bytes [92, 34]]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (.bytes [34]) (call17) (rt18) = .ok res19 rt20) →
    (∀ ctx, om.binaryOp ctx 0 (res19) (.bytes [34]) (rt20) = .ok res21 rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (res21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w11g_Lib_imaplib_py_IMAP4__quote_wp : w11g_Lib_imaplib_py_IMAP4__quote_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__quote_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w11g_Lib_imaplib_py_IMAP4__untagged_response_code : Code :=
{
  name := "_untagged_response"
  qualname := "IMAP4._untagged_response"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "NO", .str "untagged_responses[", .str "] => "]
  names := #["untagged_responses", "pop", "debug", "_mesg"]
  localsplusnames := #["self", "typ", "dat", "name", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w11g_Lib_imaplib_py_IMAP4__untagged_response_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w11g_Lib_imaplib_py_IMAP4__untagged_response_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, evalCompareOp om ctx 88 (arg1) (.str "NO") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w11g_Lib_imaplib_py_IMAP4__untagged_response_wp : w11g_Lib_imaplib_py_IMAP4__untagged_response_spec := by
  unfold w11g_Lib_imaplib_py_IMAP4__untagged_response_spec
  intros
  bytecode_wp

def entries : List Entry := [
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-fetch"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.fetch"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1f7dccb0929593dd)."
    source := "Lib/imaplib.py:IMAP4.fetch"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_fetch_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_fetch_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-getacl"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.getacl"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=a7c0210f9ea2335d)."
    source := "Lib/imaplib.py:IMAP4.getacl"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_getacl_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_getacl_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-getannotation"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.getannotation"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=9008126c57dc4345)."
    source := "Lib/imaplib.py:IMAP4.getannotation"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_getannotation_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_getannotation_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-getquota"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.getquota"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=a7c0210f9ea2335d)."
    source := "Lib/imaplib.py:IMAP4.getquota"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_getquota_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_getquota_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-list"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.list"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=1f7dccb0929593dd)."
    source := "Lib/imaplib.py:IMAP4.list"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_list_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_list_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-login"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.login"]
    statement := "Certified bytecode WP with E37 blind external spec (8/9 non-trivial mutants killed, 1 paths, sha256=09646c587ce8eebc)."
    source := "Lib/imaplib.py:IMAP4.login"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_login_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_login_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--CRAM-MD5-AUTH"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._CRAM_MD5_AUTH"]
    statement := "Certified bytecode WP with E37 blind external spec (4/6 non-trivial mutants killed, 3 paths, sha256=f4a4c3db0ef641b5)."
    source := "Lib/imaplib.py:IMAP4._CRAM_MD5_AUTH"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__CRAM_MD5_AUTH_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-lsub"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.lsub"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=1f7dccb0929593dd)."
    source := "Lib/imaplib.py:IMAP4.lsub"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_lsub_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_lsub_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-myrights"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.myrights"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=647b949ffb34cfe1)."
    source := "Lib/imaplib.py:IMAP4.myrights"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_myrights_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_myrights_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-namespace"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.namespace"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7b883a329ad17e04)."
    source := "Lib/imaplib.py:IMAP4.namespace"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_namespace_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_namespace_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-noop"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.noop"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 1 paths, sha256=68c40620b6cbb233)."
    source := "Lib/imaplib.py:IMAP4.noop"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_noop_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_noop_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-partial"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.partial"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=a8e3bdca3cb3280b)."
    source := "Lib/imaplib.py:IMAP4.partial"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_partial_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_partial_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-proxyauth"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.proxyauth"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=3496ebedd7056d2d)."
    source := "Lib/imaplib.py:IMAP4.proxyauth"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_proxyauth_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_proxyauth_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-rename"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.rename"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c5593d42a22909a5)."
    source := "Lib/imaplib.py:IMAP4.rename"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_rename_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_rename_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-setacl"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.setacl"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=07372d3ad0cae9c6)."
    source := "Lib/imaplib.py:IMAP4.setacl"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_setacl_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_setacl_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-setquota"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.setquota"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3b4ce87f77f0c8ea)."
    source := "Lib/imaplib.py:IMAP4.setquota"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_setquota_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_setquota_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-status"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.status"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1f7dccb0929593dd)."
    source := "Lib/imaplib.py:IMAP4.status"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_status_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_status_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-store"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.store"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=6cc9f4533cddf428)."
    source := "Lib/imaplib.py:IMAP4.store"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_store_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_store_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-subscribe"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.subscribe"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=09d0d076027f310c)."
    source := "Lib/imaplib.py:IMAP4.subscribe"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_subscribe_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_subscribe_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4-unsubscribe"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4.unsubscribe"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=09d0d076027f310c)."
    source := "Lib/imaplib.py:IMAP4.unsubscribe"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4_unsubscribe_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4_unsubscribe_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--append-untagged"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._append_untagged"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 2 paths, sha256=4543e2e2b1cfba4e)."
    source := "Lib/imaplib.py:IMAP4._append_untagged"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__append_untagged_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__append_untagged_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--check-bye"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._check_bye"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 3 paths, sha256=e35ae9d6464b4118)."
    source := "Lib/imaplib.py:IMAP4._check_bye"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__check_bye_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__check_bye_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--command-complete"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._command_complete"]
    statement := "Certified bytecode WP with E37 blind external spec (9/16 non-trivial mutants killed, 1 paths, sha256=08fa80c07bbab1a9)."
    source := "Lib/imaplib.py:IMAP4._command_complete"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__command_complete_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__command_complete_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--get-capabilities"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._get_capabilities"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 1 paths, sha256=b999736907cb4405)."
    source := "Lib/imaplib.py:IMAP4._get_capabilities"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__get_capabilities_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__get_capabilities_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--get-line"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._get_line"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 3 paths, sha256=245c6faf0bb8b8c9)."
    source := "Lib/imaplib.py:IMAP4._get_line"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__get_line_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__get_line_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--match"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._match"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 2 paths, sha256=3da6fdf293f5deaa)."
    source := "Lib/imaplib.py:IMAP4._match"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__match_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__match_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--new-tag"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._new_tag"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=970c0bd32c9d33f2)."
    source := "Lib/imaplib.py:IMAP4._new_tag"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__new_tag_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__new_tag_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--set-quote"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._set_quote"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 2 paths, sha256=d273c87a38bcee54)."
    source := "Lib/imaplib.py:IMAP4._set_quote"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__set_quote_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__set_quote_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--quote"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._quote"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 3 paths, sha256=4ee8ce55de50d404)."
    source := "Lib/imaplib.py:IMAP4._quote"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__quote_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__quote_wp },
  { id := "bytecode-wp-w11g-Lib-imaplib-py-IMAP4--untagged-response"
    pyFile := "Lib/imaplib.py"
    pyFns := ["IMAP4._untagged_response"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 1 paths, sha256=31b9a922a38e4215)."
    source := "Lib/imaplib.py:IMAP4._untagged_response"
    status := .proven
    prop := ``w11g_Lib_imaplib_py_IMAP4__untagged_response_spec
    thm := some ``w11g_Lib_imaplib_py_IMAP4__untagged_response_wp }
]

end PyLean.Bytecode.Wave11g
