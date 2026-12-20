import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17bf): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17bf

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_code (k_4 : Val) : Code :=
{
  name := "update_help_changes"
  qualname := "HelpFrame.update_help_changes"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 12
  consts := #[.str "Clear and rebuild the HelpFiles section in changes", .str "main", .str "HelpFiles", .str ";", k_4]
  names := #["changes", "range", "len", "user_helplist", "add_option", "str", "join"]
  localsplusnames := #["self", "num"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 82 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 84 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (k_4 mp1 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "changes" r = .error (.exc ev4) { r with rt := rt5 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 3 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt23 rt24 : Rt) (k_4 mp1 g4 res6 g9 g11 arg0 a14 call15 res17 call19 it21 idx22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "changes" r = .ok g4 { r with rt := rt5 }) →
    (∀ ctx, om.binaryOp ctx 26 (g4) (.str "main") (rt5) = .ok res6 rt7) →
    (∀ ctx, om.setItem ctx (res6) (.str "HelpFiles") (mp1) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "range" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "len" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (arg0) "user_helplist" (rt12) = .ok a14 rt13) →
    (methodParts (g11) (rt13) = .ok none (rt13)) →
    (isFunction (g11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call15) (Val.int 1) (rt16) = .ok res17 rt18) →
    (methodParts (g9) (rt18) = .ok none (rt18)) →
    (isFunction (g9) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [Val.int 1, res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call19) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt8 rt10 rt12 rt13 rt16 rt18 rt20 rt23 rt26 rt28 rt29 rt33 rt35 rt36 rt39 rt42 rt44 rt46 rt48 rt50 rt51 : Rt) (k_4 mp1 g4 res6 g9 g11 arg0 a14 call15 res17 call19 it21 idx22 item24 idx25 g27 m30 self31 g32 call34 m37 self38 a40 res41 res43 res45 call47 call49 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "changes" r = .ok g4 { r with rt := rt5 }) →
    (∀ ctx, om.binaryOp ctx 26 (g4) (.str "main") (rt5) = .ok res6 rt7) →
    (∀ ctx, om.setItem ctx (res6) (.str "HelpFiles") (mp1) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "range" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "len" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (arg0) "user_helplist" (rt12) = .ok a14 rt13) →
    (methodParts (g11) (rt13) = .ok none (rt13)) →
    (isFunction (g11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call15) (Val.int 1) (rt16) = .ok res17 rt18) →
    (methodParts (g9) (rt18) = .ok none (rt18)) →
    (isFunction (g9) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [Val.int 1, res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call19) : RM (List Val)) (rt20) = .ok [it21, idx22] rt23) →
    (∀ e, (virtualNext e (it21) (idx22) : RM (Option (Val × Val))) (rt23) = .ok (some (item24, idx25)) rt26) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "changes" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getMethod ctx (g27) "add_option" (rt28) = .ok (m30, self31) rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "str" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [item24]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str ";") "join" (rt35) = .ok (m37, self38) rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "user_helplist" (rt36) = .ok a40 rt39) →
    (∀ ctx, om.binaryOp ctx 10 (item24) (Val.int 1) (rt39) = .ok res41 rt42) →
    (∀ ctx, om.binaryOp ctx 26 (a40) (res41) (rt42) = .ok res43 rt44) →
    (∀ ctx, om.binaryOp ctx 26 (res43) (k_4) (rt44) = .ok res45 rt46) →
    (methodParts (m37) (rt46) = .ok none (rt46)) →
    (isFunction (m37) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [res45]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (methodParts (m30) (rt48) = .ok none (rt48)) →
    (isFunction (m30) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [.str "main", .str "HelpFiles", call34, call47]) [] (rt48) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    ((rt50).pendingExc = .null) →
    (∀ e, (virtualNext e (it21) (idx25) : RM (Option (Val × Val))) (rt50) = .ok none rt51) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_wp : w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_spec := by
  unfold w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_code : Code :=
{
  name := "load_helplist"
  qualname := "HelpFrame.load_helplist"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.int (0), .str "end"]
  names := #["idleConf", "GetAllExtraHelpSourcesList", "user_helplist", "helplist", "delete", "insert", "END", "set_add_delete_state"]
  localsplusnames := #["self", "help_item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "idleConf" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt8 rt10 rt14 rt15 rt19 rt20 rt21 rt25 : Rt) (g1 a4 call5 arg0 a9 m11 self12 call13 a16 it17 idx18 m22 self23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "idleConf" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "GetAllExtraHelpSourcesList" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "user_helplist" (call5) (rt6) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "helplist" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "delete" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [Val.int 0, .str "end"]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "user_helplist" (rt14) = .ok a16 rt15) →
    (∀ e c, (getIterStack e c (a16) : RM (List Val)) (rt15) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "set_add_delete_state" (rt20) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) []) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt8 rt10 rt14 rt15 rt19 rt22 rt23 rt25 rt29 rt31 rt33 rt34 rt35 rt39 : Rt) (g1 a4 call5 arg0 a9 m11 self12 call13 a16 it17 idx18 item20 idx21 a24 m26 self27 g28 res30 call32 m36 self37 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "idleConf" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "GetAllExtraHelpSourcesList" (rt2) = .ok a4 rt3) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) []) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "user_helplist" (call5) (rt6) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "helplist" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "delete" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [Val.int 0, .str "end"]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "user_helplist" (rt14) = .ok a16 rt15) →
    (∀ e c, (getIterStack e c (a16) : RM (List Val)) (rt15) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok (some (item20, idx21)) rt22) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "helplist" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "insert" (rt23) = .ok (m26, self27) rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "END" r = .ok g28 { r with rt := rt29 }) →
    (∀ ctx, om.binaryOp ctx 26 (item20) (Val.int 0) (rt29) = .ok res30 rt31) →
    (methodParts (m26) (rt31) = .ok none (rt31)) →
    (isFunction (m26) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [g28, res30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ((rt33).pendingExc = .null) →
    (∀ e, (virtualNext e (it17) (idx21) : RM (Option (Val × Val))) (rt33) = .ok none rt34) →
    (∀ ctx, om.getMethod ctx (arg0) "set_add_delete_state" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_wp : w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_spec := by
  unfold w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_py_Debugger_run_code (k_1 : Val) : Code :=
{
  name := "run"
  qualname := "Debugger.run"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 2
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Run the debugger.", k_1]
  names := #["nesting_level", "abort_loop", "root", "after", "interacting", "idb", "run"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 100 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_DEREF, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_DEREF, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_DEREF, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 9, 33, 65, 50, 0, 193, 50, 9, 65, 59, 3]
}

def w17bf_Lib_idlelib_debugger_py_Debugger_run_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (k_1 arg0 arg1 dv1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_run_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }) = .ok dv1 rt2) →
    (dv1 ≠ .null) →
    (∀ ctx, om.getAttr ctx (dv1) "nesting_level" (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 5 } (ev3) (rt4))

theorem w17bf_Lib_idlelib_debugger_py_Debugger_run_wp : w17bf_Lib_idlelib_debugger_py_Debugger_run_spec := by
  unfold w17bf_Lib_idlelib_debugger_py_Debugger_run_spec
  intros
  bytecode_wp


def w17bf_Lib_idlelib_debugger_py_Debugger_close_code : Code :=
{
  name := "close"
  qualname := "Debugger.close"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Close the debugger and window."]
  names := #["quit", "Exception", "interacting", "top", "bell", "stackviewer", "close", "pyshell", "close_debugger", "destroy"]
  localsplusnames := #["self", "event"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 164 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 16, 66, 42, 0, 194, 42, 11, 66, 56, 3, 194, 55, 1, 66, 56, 3]
}

def w17bf_Lib_idlelib_debugger_py_Debugger_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt9 rt10 rt12 rt16 : Rt) (arg0 m2 self3 call4 a7 a11 m13 self14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "quit" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "interacting" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.isTrue ctx (a7) (rt6) = .ok true rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "bell" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "quit" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt9 rt10 rt13 rt14 rt16 rt20 rt21 rt22 rt24 rt28 rt29 rt31 rt35 : Rt) (arg0 m2 self3 call4 a7 a11 a15 m17 self18 call19 a23 m25 self26 call27 a30 m32 self33 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "quit" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "interacting" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.isTrue ctx (a7) (rt6) = .ok false rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "stackviewer" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.isTrue ctx (a11) (rt10) = .ok true rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "stackviewer" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "close" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "stackviewer" (.none) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "pyshell" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "close_debugger" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getMethod ctx (a30) "destroy" (rt29) = .ok (m32, self33) rt31) →
    (methodParts (m32) (rt31) = .ok none (rt31)) →
    (isFunction (m32) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) []) [] (rt31) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt9 rt10 rt13 rt14 rt16 rt20 rt21 rt23 rt27 : Rt) (arg0 m2 self3 call4 a7 a11 a15 m17 self18 call19 a22 m24 self25 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "quit" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "interacting" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.isTrue ctx (a7) (rt6) = .ok false rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "stackviewer" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.isTrue ctx (a11) (rt10) = .ok false rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "pyshell" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "close_debugger" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getMethod ctx (a22) "destroy" (rt21) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) []) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt11 rt12 rt14 rt18 : Rt) (arg0 ev1 g3 a9 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "quit" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "interacting" (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)) = .ok a9 rt8) →
    (∀ ctx, om.isTrue ctx (a9) (rt8) = .ok true rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "bell" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt11 rt12 rt15 rt16 rt18 rt22 rt23 rt24 rt26 rt30 rt31 rt33 rt37 : Rt) (arg0 ev1 g3 a9 a13 a17 m19 self20 call21 a25 m27 self28 call29 a32 m34 self35 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "quit" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "interacting" (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)) = .ok a9 rt8) →
    (∀ ctx, om.isTrue ctx (a9) (rt8) = .ok false rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "stackviewer" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok true rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "stackviewer" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "close" (rt16) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "stackviewer" (.none) (rt22) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "pyshell" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "close_debugger" (rt24) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) []) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getMethod ctx (a32) "destroy" (rt31) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) []) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt11 rt12 rt15 rt16 rt18 rt22 rt23 rt25 rt29 : Rt) (arg0 ev1 g3 a9 a13 a17 m19 self20 call21 a24 m26 self27 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "quit" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "interacting" (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)) = .ok a9 rt8) →
    (∀ ctx, om.isTrue ctx (a9) (rt8) = .ok false rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "stackviewer" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok false rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "pyshell" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "close_debugger" (rt16) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "destroy" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_py_Debugger_close_wp : w17bf_Lib_idlelib_debugger_py_Debugger_close_spec := by
  unfold w17bf_Lib_idlelib_debugger_py_Debugger_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_code (k_1 : Val) : Code :=
{
  name := "sync_source_line"
  qualname := "Debugger.sync_source_line"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, k_1, .str "<>"]
  names := #["frame", "_Debugger__frame2fileline", "os", "path", "exists", "flist", "gotofileline"]
  localsplusnames := #["self", "frame", "filename", "lineno"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 69 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "frame" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "frame" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_wp : w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_spec := by
  unfold w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_code (k_5 : Val) : Code :=
{
  name := "load_stack"
  qualname := "StackViewer.load_stack"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 13
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "__name__", .str "?", .str "%s, line %d: %s", .str "%s.%s(), line %d: %s", .str "> ", k_5]
  names := #["stack", "clear", "range", "len", "f_globals", "f_code", "co_filename", "co_name", "linecache", "getline", "strip", "append", "select"]
  localsplusnames := #["self", "stack", "index", "i", "frame", "lineno", "modname", "code", "filename", "funcname", "linecache", "sourceline", "item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 168 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 34 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 133 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_CONST, arg := 5 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 101 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .JUMP_FORWARD, arg := 11 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 105 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 91 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 170 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_FAST, arg := 6 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 170 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[187, 19, 67, 50, 4, 195, 50, 4, 67, 56, 7]
}

def w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stack" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt6 rt8 rt10 rt12 rt14 rt17 rt18 : Rt) (k_5 arg1 arg0 m3 self4 call5 g7 g9 call11 call13 it15 idx16 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "stack" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "clear" (rt1) = .ok (m3, self4) rt2) →
    (methodParts (m3) (rt2) = .ok none (rt2)) →
    (isFunction (m3) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (m3) (withSelf (self4) []) [] (rt2) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "range" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "len" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g7) (rt12) = .ok none (rt12)) →
    (isFunction (g7) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call13) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    (arg2 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt6 rt8 rt10 rt12 rt14 rt17 rt18 rt19 rt23 : Rt) (k_5 arg1 arg0 m3 self4 call5 g7 g9 call11 call13 it15 idx16 arg2 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "stack" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "clear" (rt1) = .ok (m3, self4) rt2) →
    (methodParts (m3) (rt2) = .ok none (rt2)) →
    (isFunction (m3) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (m3) (withSelf (self4) []) [] (rt2) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "range" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "len" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g7) (rt12) = .ok none (rt12)) →
    (isFunction (g7) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call13) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    (arg2 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "select" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg2]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_wp : w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_spec := by
  unfold w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_code (k_2 : Val) (k_3 : Val) (k_5 : Val) (k_6 : Val) (k_10 : Val) : Code :=
{
  name := "load_dict"
  qualname := "NamespaceViewer.load_dict"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 17
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.none, .str "None", k_2, k_3, .str "nw", k_5, k_6, .str "scrollregion", .int (300), .str "height", k_10]
  names := #["prev_odict", "subframe", "frame", "list", "children", "values", "destroy", "Label", "grid", "keys", "sorted", "repr", "Entry", "insert", "update_idletasks", "winfo_reqwidth", "winfo_reqheight", "canvas", "pack"]
  localsplusnames := #["self", "odict", "force", "rpc_client", "subframe", "frame", "c", "l", "keys_list", "names", "row", "name", "value", "svalue", "width", "height", "canvas"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 180 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST, arg := 9 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 144 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 11 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 27 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 13 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 13 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 13 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 75 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 13 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 10 }, { op := .JUMP_BACKWARD, arg := 146 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 16 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 239 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .LOAD_CONST, arg := 8 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_CONST, arg := 9 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_CONST, arg := 9 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 10 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 k_5 k_6 k_10 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_code k_2 k_3 k_5 k_6 k_10) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "prev_odict" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_2 k_3 k_5 k_6 k_10 arg1 arg0 a2 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_code k_2 k_3 k_5 k_6 k_10) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "prev_odict" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ ctx, om.isTrue ctx (arg2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_wp : w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_spec := by
  unfold w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_code : Code :=
{
  name := "interaction"
  qualname := "GUIProxy.interaction"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "interaction"]
  names := #["conn", "remotecall", "oid", "wrap_frame", "wrap_info"]
  localsplusnames := #["self", "message", "frame", "info"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 rt13 rt15 rt17 rt18 rt20 : Rt) (arg0 a2 m4 self5 a7 arg1 g8 arg2 call10 g12 arg3 call14 mp16 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "remotecall" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "oid" (rt3) = .ok a7 rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "wrap_frame" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [arg2]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "wrap_info" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg3]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (mkDict ({ rt15 with heap := (rt15).heap.push (.tuple ([arg1, call10, call14] : List Val).toArray) }) = .ok mp16 rt17) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp16) : RM Unit) (rt17) = .ok () rt18) →
    (methodParts (m4) (rt18) = .ok none (rt18)) →
    (isFunction (m4) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "interaction", .ref (rt15).heap.size, mp16]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_wp : w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___code : Code :=
{
  name := "__init__"
  qualname := "FrameProxy.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "idb_adapter"]
  names := #["_conn", "_fid", "_oid", "_dictcache"]
  localsplusnames := #["self", "conn", "fid"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_conn" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt6 rt7 : Rt) (arg1 arg0 arg2 mp4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "_conn" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_fid" (arg2) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_oid" (.str "idb_adapter") (rt2) = .ok () rt3) →
    (mkDict (rt3) = .ok mp4 rt5) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp4) : RM Unit) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_dictcache" (mp4) (rt6) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___wp : w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_code : Code :=
{
  name := "_get_f_code"
  qualname := "FrameProxy._get_f_code"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "frame_code"]
  names := #["_conn", "remotecall", "_oid", "_fid", "CodeProxy"]
  localsplusnames := #["self", "cid"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt12 rt14 rt16 rt17 rt19 rt22 : Rt) (arg0 a2 m4 self5 a7 a9 mp10 call13 g15 a18 a20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "remotecall" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_oid" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_fid" (rt6) = .ok a9 rt8) →
    (mkDict ({ rt8 with heap := (rt8).heap.push (.tuple ([a9] : List Val).toArray) }) = .ok mp10 rt11) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp10) : RM Unit) (rt11) = .ok () rt12) →
    (methodParts (m4) (rt12) = .ok none (rt12)) →
    (isFunction (m4) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "frame_code", .ref (rt8).heap.size, mp10]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "CodeProxy" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_oid" (rt17) = .ok a20 rt19) →
    (methodParts (g15) (rt19) = .ok none (rt19)) →
    (isFunction (g15) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [a18, a20, call13]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_wp : w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_code : Code :=
{
  name := "_get_f_globals"
  qualname := "FrameProxy._get_f_globals"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "frame_globals"]
  names := #["_conn", "remotecall", "_oid", "_fid", "_get_dict_proxy"]
  localsplusnames := #["self", "did"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt12 rt14 rt15 rt19 : Rt) (arg0 a2 m4 self5 a7 a9 mp10 call13 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "remotecall" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_oid" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_fid" (rt6) = .ok a9 rt8) →
    (mkDict ({ rt8 with heap := (rt8).heap.push (.tuple ([a9] : List Val).toArray) }) = .ok mp10 rt11) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp10) : RM Unit) (rt11) = .ok () rt12) →
    (methodParts (m4) (rt12) = .ok none (rt12)) →
    (isFunction (m4) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "frame_globals", .ref (rt8).heap.size, mp10]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_get_dict_proxy" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [call13]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_wp : w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_code : Code :=
{
  name := "_get_f_locals"
  qualname := "FrameProxy._get_f_locals"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "frame_locals"]
  names := #["_conn", "remotecall", "_oid", "_fid", "_get_dict_proxy"]
  localsplusnames := #["self", "did"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt12 rt14 rt15 rt19 : Rt) (arg0 a2 m4 self5 a7 a9 mp10 call13 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "remotecall" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_oid" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_fid" (rt6) = .ok a9 rt8) →
    (mkDict ({ rt8 with heap := (rt8).heap.push (.tuple ([a9] : List Val).toArray) }) = .ok mp10 rt11) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp10) : RM Unit) (rt11) = .ok () rt12) →
    (methodParts (m4) (rt12) = .ok none (rt12)) →
    (isFunction (m4) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "frame_locals", .ref (rt8).heap.size, mp10]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_get_dict_proxy" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [call13]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_wp : w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_code : Code :=
{
  name := "keys"
  qualname := "DictProxy.keys"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "dict_keys_list"]
  names := #["_conn", "remotecall", "_oid", "_did"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt12 rt14 : Rt) (arg0 a2 m4 self5 a7 a9 mp10 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "remotecall" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_oid" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_did" (rt6) = .ok a9 rt8) →
    (mkDict ({ rt8 with heap := (rt8).heap.push (.tuple ([a9] : List Val).toArray) }) = .ok mp10 rt11) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp10) : RM Unit) (rt11) = .ok () rt12) →
    (methodParts (m4) (rt12) = .ok none (rt12)) →
    (isFunction (m4) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "dict_keys_list", .ref (rt8).heap.size, mp10]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_wp : w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___code : Code :=
{
  name := "__getitem__"
  qualname := "DictProxy.__getitem__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "dict_item"]
  names := #["_conn", "remotecall", "_oid", "_did"]
  localsplusnames := #["self", "key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt12 rt14 : Rt) (arg0 a2 m4 self5 a7 a9 arg1 mp10 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "remotecall" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_oid" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_did" (rt6) = .ok a9 rt8) →
    (mkDict ({ rt8 with heap := (rt8).heap.push (.tuple ([a9, arg1] : List Val).toArray) }) = .ok mp10 rt11) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp10) : RM Unit) (rt11) = .ok () rt12) →
    (methodParts (m4) (rt12) = .ok none (rt12)) →
    (isFunction (m4) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "dict_item", .ref (rt8).heap.size, mp10]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___wp : w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_code : Code :=
{
  name := "run"
  qualname := "IdbProxy.run"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "run"]
  names := #["conn", "asyncqueue", "oid", "shell", "interp", "active_seq"]
  localsplusnames := #["self", "cmd", "locals", "seq"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt10 rt12 rt13 rt15 rt17 : Rt) (arg0 a2 m4 self5 a7 arg1 mp8 call11 a14 a16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "conn" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "asyncqueue" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "oid" (rt3) = .ok a7 rt6) →
    (mkDict ({ rt6 with heap := (rt6).heap.push (.tuple ([arg1] : List Val).toArray) }) = .ok mp8 rt9) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp8) : RM Unit) (rt9) = .ok () rt10) →
    (methodParts (m4) (rt10) = .ok none (rt10)) →
    (isFunction (m4) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "run", .ref (rt6).heap.size, mp8]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "shell" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "interp" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.setAttr ctx (a16) "active_seq" (call11) (rt15) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_wp : w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_code : Code :=
{
  name := "start_remote_debugger"
  qualname := "start_remote_debugger"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Start the subprocess debugger, initialize the debugger GUI and RPC link\n\nRequest the RPCServer start the Python subprocess debugger and link.  Set\nup the Idle side of the split debugger by instantiating the IdbProxy,\ndebugger GUI, and debugger GUIAdapter objects and linking them together.\n\nRegister the GUIAdapter with the RPCClient to handle debugger GUI\ninteraction requests coming from the subprocess debugger via the GUIProxy.\n\nThe IdbAdapter will pass execution and environment requests coming from the\nIdle debugger GUI to the subprocess debugger via the IdbProxy.\n\n", .str "exec", .str "start_the_debugger"]
  names := #["remotecall", "gui_adap_oid", "idb_adap_oid", "IdbProxy", "debugger", "Debugger", "GUIAdapter", "register"]
  localsplusnames := #["rpcclt", "pyshell", "idb_proxy", "gui", "gui_adap"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_GLOBAL, arg := 2 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "remotecall" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt11 rt13 rt15 rt17 rt19 rt20 rt23 rt25 rt27 rt28 rt32 rt34 : Rt) (arg0 m2 self3 g4 mp6 call9 g12 arg1 g14 call16 g18 a21 call22 g24 call26 m29 self30 g31 call33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "remotecall" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "gui_adap_oid" r = .ok g4 { r with rt := rt5 }) →
    (mkDict ({ rt5 with heap := (rt5).heap.push (.tuple ([g4] : List Val).toArray) }) = .ok mp6 rt7) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp6) : RM Unit) (rt7) = .ok () rt8) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "exec", .str "start_the_debugger", .ref (rt5).heap.size, mp6]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ((dictSetStr f.globals "idb_adap_oid" (call9) : RM Unit) (rt10) = .ok () rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "IdbProxy" r = .ok g12 { r with rt := rt13 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "idb_adap_oid" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g12) (rt15) = .ok none (rt15)) →
    (isFunction (g12) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg0, arg1, g14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "debugger" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (g18) "Debugger" (rt19) = .ok a21 rt20) →
    (methodParts (a21) (rt20) = .ok none (rt20)) →
    (isFunction (a21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (a21) (withSelf (.null) [arg1, call16]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "GUIAdapter" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg0, call22]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "register" (rt27) = .ok (m29, self30) rt28) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "gui_adap_oid" r = .ok g31 { r with rt := rt32 }) →
    (methodParts (m29) (rt32) = .ok none (rt32)) →
    (isFunction (m29) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [g31, call26]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (call22) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_wp : w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_code : Code :=
{
  name := "close_subprocess_debugger"
  qualname := "close_subprocess_debugger"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "exec", .str "stop_the_debugger"]
  names := #["remotecall", "idb_adap_oid"]
  localsplusnames := #["rpcclt"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "remotecall" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 : Rt) (arg0 m2 self3 g4 mp6 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "remotecall" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "idb_adap_oid" r = .ok g4 { r with rt := rt5 }) →
    (mkDict ({ rt5 with heap := (rt5).heap.push (.tuple ([g4] : List Val).toArray) }) = .ok mp6 rt7) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp6) : RM Unit) (rt7) = .ok () rt8) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "exec", .str "stop_the_debugger", .ref (rt5).heap.size, mp6]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_wp : w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_spec := by
  unfold w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_code (k_3 : Val) : Code :=
{
  name := "SetMenu"
  qualname := "DynOptionMenu.SetMenu"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "\nclear and reload the menu with a new set of options.\nvalueList - list of new options\nvalue - initial value to set the optionmenu's menubutton to\n", .str "menu", .str "end", k_3]
  names := #["delete", "add_command", "_setit", "variable", "command", "set"]
  localsplusnames := #["self", "valueList", "value", "item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (.str "menu") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt11 rt13 rt14 rt16 rt20 : Rt) (k_3 arg0 res1 m4 self5 call6 arg1 it8 idx9 arg2 a15 m17 self18 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (.str "menu") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    (∀ ctx, om.getMethod ctx (res1) "delete" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [Val.int 0, .str "end"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ ctx, om.isTrue ctx (arg2) (rt11) = .ok true rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "variable" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "set" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [arg2]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt11 rt13 : Rt) (k_3 arg0 res1 m4 self5 call6 arg1 it8 idx9 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (.str "menu") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    (∀ ctx, om.getMethod ctx (res1) "delete" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [Val.int 0, .str "end"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ ctx, om.isTrue ctx (arg2) (rt11) = .ok false rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt13 rt15 rt16 rt20 rt21 rt23 rt26 rt29 rt30 rt32 rt33 rt35 rt39 : Rt) (k_3 arg0 res1 m4 self5 call6 arg1 it8 idx9 item11 idx12 res14 m17 self18 g19 a22 a24 call25 callkw28 arg2 a34 m36 self37 call38 : Val) (kw27 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (.str "menu") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    (∀ ctx, om.getMethod ctx (res1) "delete" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [Val.int 0, .str "end"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (.str "menu") (rt13) = .ok res14 rt15) →
    (∀ ctx, om.getMethod ctx (res14) "add_command" (rt15) = .ok (m17, self18) rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_setit" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (arg0) "variable" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "command" (rt21) = .ok a24 rt23) →
    (methodParts (g19) (rt23) = .ok none (rt23)) →
    (isFunction (g19) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [a22, item11, a24]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (kwNames (k_3) (rt26) = .ok kw27 (rt26)) →
    (methodParts (m17) (rt26) = .ok none (rt26)) →
    (isFunction (m17) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [item11, call25]) kw27 (rt26) = .ok callkw28 rt29) →
    (rt29.pendingExc = .null) →
    ((rt29).pendingExc = .null) →
    (∀ e, (virtualNext e (it8) (idx12) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    (∀ ctx, om.isTrue ctx (arg2) (rt30) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "variable" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getMethod ctx (a34) "set" (rt33) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [arg2]) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt10 rt13 rt15 rt16 rt20 rt21 rt23 rt26 rt29 rt30 rt32 : Rt) (k_3 arg0 res1 m4 self5 call6 arg1 it8 idx9 item11 idx12 res14 m17 self18 g19 a22 a24 call25 callkw28 arg2 : Val) (kw27 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_code k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (.str "menu") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok res1 rt2) →
    (∀ ctx, om.getMethod ctx (res1) "delete" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [Val.int 0, .str "end"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (.str "menu") (rt13) = .ok res14 rt15) →
    (∀ ctx, om.getMethod ctx (res14) "add_command" (rt15) = .ok (m17, self18) rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_setit" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (arg0) "variable" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "command" (rt21) = .ok a24 rt23) →
    (methodParts (g19) (rt23) = .ok none (rt23)) →
    (isFunction (g19) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [a22, item11, a24]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (kwNames (k_3) (rt26) = .ok kw27 (rt26)) →
    (methodParts (m17) (rt26) = .ok none (rt26)) →
    (isFunction (m17) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [item11, call25]) kw27 (rt26) = .ok callkw28 rt29) →
    (rt29.pendingExc = .null) →
    ((rt29).pendingExc = .null) →
    (∀ e, (virtualNext e (it8) (idx12) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    (∀ ctx, om.isTrue ctx (arg2) (rt30) = .ok false rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_wp : w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_spec := by
  unfold w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_code : Code :=
{
  name := "rmenu_check_copy"
  qualname := "EditorWindow.rmenu_check_copy"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "sel.first", .str "normal", .str "disabled"]
  names := #["text", "index", "TclError"]
  localsplusnames := #["self", "indx"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 27, 42, 0, 170, 11, 57, 3, 184, 1, 57, 3]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "index" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "sel.first"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.str "normal") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "index" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "sel.first"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.str "disabled") { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.str "disabled") { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_code : Code :=
{
  name := "rmenu_check_paste"
  qualname := "EditorWindow.rmenu_check_paste"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "tk::GetSelection", .str "CLIPBOARD", .str "normal", .str "disabled"]
  names := #["text", "tk", "call", "TclError"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 49, 54, 0, 182, 11, 65, 5, 3, 193, 4, 1, 65, 5, 3]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt11 : Rt) (arg0 a2 a4 m6 self7 a9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "tk" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "call" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.str "tk::GetSelection", a9, .str "CLIPBOARD"]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.str "normal") { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.str "disabled") { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code : Code :=
{
  name := "open_module"
  qualname := "EditorWindow.open_module"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get module name from user and open it.\n\nReturn module path or None for calls by open_module_browser\nwhen latter is not invoked in named editor window.\n", .str "sel.first", .str "sel.last", .str "Open Module", .str "Enter the name of a Python module\nto search on sys.path and open:"]
  names := #["text", "get", "strip", "TclError", "query", "ModuleName", "result", "flist", "open", "io", "loadfile"]
  localsplusnames := #["self", "name", "file_path"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 75 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 1 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 140 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 42, 66, 42, 0, 194, 42, 13, 66, 58, 3, 194, 57, 1, 66, 58, 3]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt12 rt14 rt15 rt17 rt20 rt21 : Rt) (arg0 a2 m4 self5 call6 m9 self10 call11 g13 a16 a18 call19 a22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "sel.first", .str "sel.last"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call6) "strip" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "query" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "ModuleName" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt15) = .ok a18 rt17) →
    (methodParts (a16) (rt17) = .ok none (rt17)) →
    (isFunction (a16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [a18, .str "Open Module", .str "Enter the name of a Python module\nto search on sys.path and open:", call11]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call19) "result" (rt20) = .ok a22 rt21) →
    (2 < f.fast.size) →
    (a22 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (a22) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt12 rt14 rt15 rt17 rt20 rt21 rt23 rt26 rt27 rt29 rt33 : Rt) (arg0 a2 m4 self5 call6 m9 self10 call11 g13 a16 a18 call19 a22 a24 a28 m30 self31 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "sel.first", .str "sel.last"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call6) "strip" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "query" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "ModuleName" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt15) = .ok a18 rt17) →
    (methodParts (a16) (rt17) = .ok none (rt17)) →
    (isFunction (a16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [a18, .str "Open Module", .str "Enter the name of a Python module\nto search on sys.path and open:", call11]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call19) "result" (rt20) = .ok a22 rt21) →
    (2 < f.fast.size) →
    (a22 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "flist" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok true rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "flist" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "open" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [a22]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (a22) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt12 rt14 rt15 rt17 rt20 rt21 rt23 rt26 rt27 rt29 rt33 : Rt) (arg0 a2 m4 self5 call6 m9 self10 call11 g13 a16 a18 call19 a22 a24 a28 m30 self31 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "sel.first", .str "sel.last"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call6) "strip" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "query" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "ModuleName" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt15) = .ok a18 rt17) →
    (methodParts (a16) (rt17) = .ok none (rt17)) →
    (isFunction (a16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [a18, .str "Open Module", .str "Enter the name of a Python module\nto search on sys.path and open:", call11]) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call19) "result" (rt20) = .ok a22 rt21) →
    (2 < f.fast.size) →
    (a22 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "flist" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.isTrue ctx (a24) (rt23) = .ok false rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "loadfile" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [a22]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (a22) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt15 rt16 : Rt) (arg0 ev1 g3 g8 a11 a13 call14 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) → loadGlobal e "query" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "ModuleName" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt10) = .ok a13 rt12) →
    (methodParts (a11) (rt12) = .ok none (rt12)) →
    (isFunction (a11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [a13, .str "Open Module", .str "Enter the name of a Python module\nto search on sys.path and open:", .str ""]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call14) "result" (rt15) = .ok a17 rt16) →
    (2 < f.fast.size) →
    (a17 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (a17) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt15 rt16 rt18 rt21 rt22 rt24 rt28 : Rt) (arg0 ev1 g3 g8 a11 a13 call14 a17 a19 a23 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) → loadGlobal e "query" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "ModuleName" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt10) = .ok a13 rt12) →
    (methodParts (a11) (rt12) = .ok none (rt12)) →
    (isFunction (a11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [a13, .str "Open Module", .str "Enter the name of a Python module\nto search on sys.path and open:", .str ""]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call14) "result" (rt15) = .ok a17 rt16) →
    (2 < f.fast.size) →
    (a17 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "flist" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.isTrue ctx (a19) (rt18) = .ok true rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "flist" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "open" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [a17]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (a17) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt15 rt16 rt18 rt21 rt22 rt24 rt28 : Rt) (arg0 ev1 g3 g8 a11 a13 call14 a17 a19 a23 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) → loadGlobal e "query" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "ModuleName" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt10) = .ok a13 rt12) →
    (methodParts (a11) (rt12) = .ok none (rt12)) →
    (isFunction (a11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [a13, .str "Open Module", .str "Enter the name of a Python module\nto search on sys.path and open:", .str ""]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call14) "result" (rt15) = .ok a17 rt16) →
    (2 < f.fast.size) →
    (a17 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "flist" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.isTrue ctx (a19) (rt18) = .ok false rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "loadfile" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [a17]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (a17) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_code : Code :=
{
  name := "ispythonsource"
  qualname := "EditorWindow.ispythonsource"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.bool true, .str "1.0", .str "1.0 lineend", .str "#!", .str "python"]
  names := #["os", "path", "isdir", "splitext", "basename", "normcase", "py_extensions", "text", "get", "startswith"]
  localsplusnames := #["self", "filename", "base", "ext", "line"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_code) →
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
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.bool true) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 : Rt) (arg1 g3 a6 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "os" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "path" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "isdir" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.bool true) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt18 rt22 rt23 rt25 rt29 rt31 rt34 rt36 rt37 rt39 rt43 rt45 rt47 : Rt) (arg1 g3 a6 m8 self9 call10 g14 a17 m19 self20 g21 a24 m26 self27 call28 call30 u32 u33 g35 a38 m40 self41 call42 g44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "os" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "path" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "isdir" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "os" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "path" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "splitext" (rt16) = .ok (m19, self20) rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "os" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "path" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "basename" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [arg1]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (m19) (rt29) = .ok none (rt29)) →
    (isFunction (m19) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call28]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call30) 2 none : RM (List Val)) (rt31) = .ok [u32, u33] rt34) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "os" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (g35) "path" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "normcase" (rt37) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [u33]) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "py_extensions" r = .ok g44 { r with rt := rt45 }) →
    (∀ ctx, om.contains ctx (g44) (call42) (rt45) = .ok true rt47) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.bool true) { rt47 with pyRecursionRemaining := (rt47).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt18 rt22 rt23 rt25 rt29 rt31 rt34 rt36 rt37 rt39 rt43 rt45 rt47 rt48 rt50 rt54 rt55 rt59 rt61 rt63 : Rt) (arg1 g3 a6 m8 self9 call10 g14 a17 m19 self20 g21 a24 m26 self27 call28 call30 u32 u33 g35 a38 m40 self41 call42 g44 arg0 a49 m51 self52 call53 m56 self57 call58 : Val) (in62 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "os" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "path" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "isdir" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "os" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "path" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "splitext" (rt16) = .ok (m19, self20) rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "os" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "path" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "basename" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [arg1]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (m19) (rt29) = .ok none (rt29)) →
    (isFunction (m19) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call28]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call30) 2 none : RM (List Val)) (rt31) = .ok [u32, u33] rt34) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "os" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (g35) "path" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "normcase" (rt37) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [u33]) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "py_extensions" r = .ok g44 { r with rt := rt45 }) →
    (∀ ctx, om.contains ctx (g44) (call42) (rt45) = .ok false rt47) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.getMethod ctx (a49) "get" (rt48) = .ok (m51, self52) rt50) →
    (methodParts (m51) (rt50) = .ok none (rt50)) →
    (isFunction (m51) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m51) (withSelf (self52) [.str "1.0", .str "1.0 lineend"]) [] (rt50) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call53) "startswith" (rt54) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) [.str "#!"]) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call58) (rt59) = .ok true rt61) →
    (∀ ctx, om.contains ctx (call53) (.str "python") (rt61) = .ok in62 rt63) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (.bool (((if in62 then 1 else 0) ^^^ 0) != 0)) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt18 rt22 rt23 rt25 rt29 rt31 rt34 rt36 rt37 rt39 rt43 rt45 rt47 rt48 rt50 rt54 rt55 rt59 rt61 : Rt) (arg1 g3 a6 m8 self9 call10 g14 a17 m19 self20 g21 a24 m26 self27 call28 call30 u32 u33 g35 a38 m40 self41 call42 g44 arg0 a49 m51 self52 call53 m56 self57 call58 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "os" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "path" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "isdir" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "os" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "path" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "splitext" (rt16) = .ok (m19, self20) rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "os" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "path" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "basename" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [arg1]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (m19) (rt29) = .ok none (rt29)) →
    (isFunction (m19) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call28]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call30) 2 none : RM (List Val)) (rt31) = .ok [u32, u33] rt34) →
    (2 < f.fast.size) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "os" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (g35) "path" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "normcase" (rt37) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [u33]) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "py_extensions" r = .ok g44 { r with rt := rt45 }) →
    (∀ ctx, om.contains ctx (g44) (call42) (rt45) = .ok false rt47) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.getMethod ctx (a49) "get" (rt48) = .ok (m51, self52) rt50) →
    (methodParts (m51) (rt50) = .ok none (rt50)) →
    (isFunction (m51) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m51) (withSelf (self52) [.str "1.0", .str "1.0 lineend"]) [] (rt50) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call53) "startswith" (rt54) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) [.str "#!"]) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call58) (rt59) = .ok false rt61) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (call58) { rt61 with pyRecursionRemaining := (rt61).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_code (k_1 : Val) : Code :=
{
  name := "_addcolorizer"
  qualname := "EditorWindow._addcolorizer"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none, k_1]
  names := #["color", "ispythonsource", "io", "filename", "ColorDelegator", "per", "insertfilterafter", "undo"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "color" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "color" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt13 rt15 rt16 rt20 rt21 rt22 rt25 rt26 rt28 rt31 rt33 rt37 : Rt) (k_1 arg0 a2 m6 self7 a9 a11 call12 m17 self18 call19 a23 a27 m29 self30 a32 a34 callkw36 : Val) (kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "color" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "ispythonsource" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt5) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "filename" (rt8) = .ok a11 rt10) →
    (methodParts (m6) (rt10) = .ok none (rt10)) →
    (isFunction (m6) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ ctx, om.getMethod ctx (arg0) "ColorDelegator" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "color" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok true rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "insertfilterafter" (rt26) = .ok (m29, self30) rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt28) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "undo" (rt31) = .ok a34 rt33) →
    (kwNames (k_1) (rt33) = .ok kw35 (rt33)) →
    (methodParts (m29) (rt33) = .ok none (rt33)) →
    (isFunction (m29) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [a32, a34]) kw35 (rt33) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt13 rt15 rt16 rt20 rt21 rt22 rt25 : Rt) (k_1 arg0 a2 m6 self7 a9 a11 call12 m17 self18 call19 a23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "color" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "ispythonsource" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt5) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "filename" (rt8) = .ok a11 rt10) →
    (methodParts (m6) (rt10) = .ok none (rt10)) →
    (isFunction (m6) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ ctx, om.getMethod ctx (arg0) "ColorDelegator" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "color" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt13 rt15 rt16 rt19 rt20 rt22 rt25 rt27 rt31 : Rt) (k_1 arg0 a2 m6 self7 a9 a11 call12 a17 a21 m23 self24 a26 a28 callkw30 : Val) (kw29 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "color" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "ispythonsource" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt5) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "filename" (rt8) = .ok a11 rt10) →
    (methodParts (m6) (rt10) = .ok none (rt10)) →
    (isFunction (m6) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok true rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "insertfilterafter" (rt20) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt22) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "undo" (rt25) = .ok a28 rt27) →
    (kwNames (k_1) (rt27) = .ok kw29 (rt27)) →
    (methodParts (m23) (rt27) = .ok none (rt27)) →
    (isFunction (m23) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [a26, a28]) kw29 (rt27) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt13 rt15 rt16 rt19 : Rt) (k_1 arg0 a2 m6 self7 a9 a11 call12 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "color" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "ispythonsource" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt5) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "filename" (rt8) = .ok a11 rt10) →
    (methodParts (m6) (rt10) = .ok none (rt10)) →
    (isFunction (m6) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok false rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_wp : w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_code (k_5 : Val) : Code :=
{
  name := "update_cursor_blink"
  qualname := "EditorWindow.update_cursor_blink"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Update the cursor blink configuration.", .str "main", .str "EditorWindow", .str "cursor-blink", .str "bool", k_5, .str "insertofftime"]
  names := #["idleConf", "GetOption", "text", "blink_off_time"]
  localsplusnames := #["self", "cursorblink"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "idleConf" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt12 rt14 rt16 : Rt) (k_5 g1 a4 callkw6 g10 a13 arg0 a15 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "idleConf" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "GetOption" (rt2) = .ok a4 rt3) →
    (kwNames (k_5) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "main", .str "EditorWindow", .str "cursor-blink", .str "bool"]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callkw6) (rt7) = .ok true rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "idleConf" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "blink_off_time" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.setItem ctx (a15) (.str "insertofftime") (a13) (rt14) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 : Rt) (k_5 g1 a4 callkw6 arg0 a11 : Val) (kw5 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "idleConf" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "GetOption" (rt2) = .ok a4 rt3) →
    (kwNames (k_5) (rt3) = .ok kw5 (rt3)) →
    (methodParts (a4) (rt3) = .ok none (rt3)) →
    (isFunction (a4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.str "main", .str "EditorWindow", .str "cursor-blink", .str "bool"]) kw5 (rt3) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callkw6) (rt7) = .ok false rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setItem ctx (a11) (.str "insertofftime") (Val.int 0) (rt10) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_code (k_5 : Val) : Code :=
{
  name := "set_notabs_indentwidth"
  qualname := "EditorWindow.set_notabs_indentwidth"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Update the indentwidth if changed and not using tabs in this window", .str "main", .str "Indent", .str "num-spaces", .str "int", k_5]
  names := #["usetabs", "idleConf", "GetOption", "indentwidth"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "usetabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_5 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "usetabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt11 rt12 : Rt) (k_5 arg0 a2 g5 a8 callkw10 : Val) (kw9 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "usetabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "idleConf" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "GetOption" (rt6) = .ok a8 rt7) →
    (kwNames (k_5) (rt7) = .ok kw9 (rt7)) →
    (methodParts (a8) (rt7) = .ok none (rt7)) →
    (isFunction (a8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (a8) (withSelf (.null) [.str "main", .str "Indent", .str "num-spaces", .str "int"]) kw9 (rt7) = .ok callkw10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "indentwidth" (callkw10) (rt11) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_close_code : Code :=
{
  name := "close"
  qualname := "EditorWindow.close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "cancel"]
  names := #["maybesave", "str", "_close", "AttributeError"]
  localsplusnames := #["self", "reply"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 49, 53, 0, 181, 11, 65, 4, 3, 193, 3, 1, 65, 4, 3]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "maybesave" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "maybesave" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_close_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_close_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow__close_code (k_0 : Val) : Code :=
{
  name := "_close"
  qualname := "EditorWindow._close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[k_0]
  names := #["io", "filename", "update_recent_files_list", "window", "unregister_callback", "postwindowsmenu", "unload_extensions", "close", "undo", "color", "text", "tkinter_vars", "per", "top", "destroy", "close_hook"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow__close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt12 rt16 rt18 rt19 rt21 rt24 rt25 rt29 rt30 rt32 rt36 rt37 rt38 rt39 rt42 rt43 rt45 rt49 rt50 rt51 rt52 rt53 rt55 rt59 rt60 rt61 rt63 rt67 rt68 rt71 rt72 rt76 : Rt) (k_0 arg0 a2 a4 m8 self9 a11 a13 callkw15 g17 a20 a22 call23 m26 self27 call28 a31 m33 self34 call35 a40 a44 m46 self47 call48 a54 m56 self57 call58 a62 m64 self65 call66 a69 m73 self74 call75 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "update_recent_files_list" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt7) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "filename" (rt10) = .ok a13 rt12) →
    (kwNames (k_0) (rt12) = .ok kw14 (rt12)) →
    (methodParts (m8) (rt12) = .ok none (rt12)) →
    (isFunction (m8) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a13]) kw14 (rt12) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "window" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "unregister_callback" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt19) = .ok a22 rt21) →
    (methodParts (a20) (rt21) = .ok none (rt21)) →
    (isFunction (a20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [a22]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "close" (rt30) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt37) = .ok () rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.isTrue ctx (a40) (rt39) = .ok true rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "close" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "color" (.none) (rt49) = .ok () rt50) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt50) = .ok () rt51) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt51) = .ok () rt52) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt52) = .ok a54 rt53) →
    (∀ ctx, om.getMethod ctx (a54) "close" (rt53) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) []) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt59) = .ok () rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt60) = .ok a62 rt61) →
    (∀ ctx, om.getMethod ctx (a62) "destroy" (rt61) = .ok (m64, self65) rt63) →
    (methodParts (m64) (rt63) = .ok none (rt63)) →
    (isFunction (m64) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (m64) (withSelf (self65) []) [] (rt63) = .ok call66 rt67) →
    (rt67.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt67) = .ok a69 rt68) →
    (∀ ctx, om.isTrue ctx (a69) (rt68) = .ok true rt71) →
    (∀ ctx, om.getMethod ctx (arg0) "close_hook" (rt71) = .ok (m73, self74) rt72) →
    (methodParts (m73) (rt72) = .ok none (rt72)) →
    (isFunction (m73) (rt72) = .ok false (rt72)) →
    (∀ ctx, om.call ctx (m73) (withSelf (self74) []) [] (rt72) = .ok call75 rt76) →
    (rt76.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 81) f none rt = .ok (.none) { rt76 with pyRecursionRemaining := (rt76).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt12 rt16 rt18 rt19 rt21 rt24 rt25 rt29 rt30 rt32 rt36 rt37 rt38 rt39 rt42 rt43 rt45 rt49 rt50 rt51 rt52 rt53 rt55 rt59 rt60 rt61 rt63 rt67 rt68 rt71 : Rt) (k_0 arg0 a2 a4 m8 self9 a11 a13 callkw15 g17 a20 a22 call23 m26 self27 call28 a31 m33 self34 call35 a40 a44 m46 self47 call48 a54 m56 self57 call58 a62 m64 self65 call66 a69 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "update_recent_files_list" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt7) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "filename" (rt10) = .ok a13 rt12) →
    (kwNames (k_0) (rt12) = .ok kw14 (rt12)) →
    (methodParts (m8) (rt12) = .ok none (rt12)) →
    (isFunction (m8) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a13]) kw14 (rt12) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "window" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "unregister_callback" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt19) = .ok a22 rt21) →
    (methodParts (a20) (rt21) = .ok none (rt21)) →
    (isFunction (a20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [a22]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "close" (rt30) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt37) = .ok () rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.isTrue ctx (a40) (rt39) = .ok true rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "close" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "color" (.none) (rt49) = .ok () rt50) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt50) = .ok () rt51) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt51) = .ok () rt52) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt52) = .ok a54 rt53) →
    (∀ ctx, om.getMethod ctx (a54) "close" (rt53) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) []) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt59) = .ok () rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt60) = .ok a62 rt61) →
    (∀ ctx, om.getMethod ctx (a62) "destroy" (rt61) = .ok (m64, self65) rt63) →
    (methodParts (m64) (rt63) = .ok none (rt63)) →
    (isFunction (m64) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (m64) (withSelf (self65) []) [] (rt63) = .ok call66 rt67) →
    (rt67.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt67) = .ok a69 rt68) →
    (∀ ctx, om.isTrue ctx (a69) (rt68) = .ok false rt71) →
    ∀ fuel : Nat, evalFrame P om (fuel + 76) f none rt = .ok (.none) { rt71 with pyRecursionRemaining := (rt71).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt12 rt16 rt18 rt19 rt21 rt24 rt25 rt29 rt30 rt32 rt36 rt37 rt38 rt39 rt42 rt43 rt44 rt45 rt47 rt51 rt52 rt53 rt55 rt59 rt60 rt63 rt64 rt68 : Rt) (k_0 arg0 a2 a4 m8 self9 a11 a13 callkw15 g17 a20 a22 call23 m26 self27 call28 a31 m33 self34 call35 a40 a46 m48 self49 call50 a54 m56 self57 call58 a61 m65 self66 call67 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "update_recent_files_list" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt7) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "filename" (rt10) = .ok a13 rt12) →
    (kwNames (k_0) (rt12) = .ok kw14 (rt12)) →
    (methodParts (m8) (rt12) = .ok none (rt12)) →
    (isFunction (m8) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a13]) kw14 (rt12) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "window" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "unregister_callback" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt19) = .ok a22 rt21) →
    (methodParts (a20) (rt21) = .ok none (rt21)) →
    (isFunction (a20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [a22]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "close" (rt30) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt37) = .ok () rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.isTrue ctx (a40) (rt39) = .ok false rt42) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt42) = .ok () rt43) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt43) = .ok () rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.getMethod ctx (a46) "close" (rt45) = .ok (m48, self49) rt47) →
    (methodParts (m48) (rt47) = .ok none (rt47)) →
    (isFunction (m48) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) []) [] (rt47) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt51) = .ok () rt52) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt52) = .ok a54 rt53) →
    (∀ ctx, om.getMethod ctx (a54) "destroy" (rt53) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) []) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt59) = .ok a61 rt60) →
    (∀ ctx, om.isTrue ctx (a61) (rt60) = .ok true rt63) →
    (∀ ctx, om.getMethod ctx (arg0) "close_hook" (rt63) = .ok (m65, self66) rt64) →
    (methodParts (m65) (rt64) = .ok none (rt64)) →
    (isFunction (m65) (rt64) = .ok false (rt64)) →
    (∀ ctx, om.call ctx (m65) (withSelf (self66) []) [] (rt64) = .ok call67 rt68) →
    (rt68.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 72) f none rt = .ok (.none) { rt68 with pyRecursionRemaining := (rt68).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt12 rt16 rt18 rt19 rt21 rt24 rt25 rt29 rt30 rt32 rt36 rt37 rt38 rt39 rt42 rt43 rt44 rt45 rt47 rt51 rt52 rt53 rt55 rt59 rt60 rt63 : Rt) (k_0 arg0 a2 a4 m8 self9 a11 a13 callkw15 g17 a20 a22 call23 m26 self27 call28 a31 m33 self34 call35 a40 a46 m48 self49 call50 a54 m56 self57 call58 a61 : Val) (kw14 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "update_recent_files_list" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt7) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "filename" (rt10) = .ok a13 rt12) →
    (kwNames (k_0) (rt12) = .ok kw14 (rt12)) →
    (methodParts (m8) (rt12) = .ok none (rt12)) →
    (isFunction (m8) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [a13]) kw14 (rt12) = .ok callkw15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "window" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "unregister_callback" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt19) = .ok a22 rt21) →
    (methodParts (a20) (rt21) = .ok none (rt21)) →
    (isFunction (a20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a20) (withSelf (.null) [a22]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt24) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getMethod ctx (a31) "close" (rt30) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt36) = .ok () rt37) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt37) = .ok () rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.isTrue ctx (a40) (rt39) = .ok false rt42) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt42) = .ok () rt43) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt43) = .ok () rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt44) = .ok a46 rt45) →
    (∀ ctx, om.getMethod ctx (a46) "close" (rt45) = .ok (m48, self49) rt47) →
    (methodParts (m48) (rt47) = .ok none (rt47)) →
    (isFunction (m48) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m48) (withSelf (self49) []) [] (rt47) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt51) = .ok () rt52) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt52) = .ok a54 rt53) →
    (∀ ctx, om.getMethod ctx (a54) "destroy" (rt53) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) []) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt59) = .ok a61 rt60) →
    (∀ ctx, om.isTrue ctx (a61) (rt60) = .ok false rt63) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt15 rt19 rt20 rt22 rt26 rt27 rt28 rt29 rt32 rt33 rt35 rt39 rt40 rt41 rt42 rt43 rt45 rt49 rt50 rt51 rt53 rt57 rt58 rt61 rt62 rt66 : Rt) (k_0 arg0 a2 a4 g7 a10 a12 call13 m16 self17 call18 a21 m23 self24 call25 a30 a34 m36 self37 call38 a44 m46 self47 call48 a52 m54 self55 call56 a59 m63 self64 call65 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "window" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "unregister_callback" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt9) = .ok a12 rt11) →
    (methodParts (a10) (rt11) = .ok none (rt11)) →
    (isFunction (a10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "close" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.isTrue ctx (a30) (rt29) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getMethod ctx (a34) "close" (rt33) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "color" (.none) (rt39) = .ok () rt40) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt40) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "close" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt49) = .ok () rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.getMethod ctx (a52) "destroy" (rt51) = .ok (m54, self55) rt53) →
    (methodParts (m54) (rt53) = .ok none (rt53)) →
    (isFunction (m54) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) []) [] (rt53) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.isTrue ctx (a59) (rt58) = .ok true rt61) →
    (∀ ctx, om.getMethod ctx (arg0) "close_hook" (rt61) = .ok (m63, self64) rt62) →
    (methodParts (m63) (rt62) = .ok none (rt62)) →
    (isFunction (m63) (rt62) = .ok false (rt62)) →
    (∀ ctx, om.call ctx (m63) (withSelf (self64) []) [] (rt62) = .ok call65 rt66) →
    (rt66.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 72) f none rt = .ok (.none) { rt66 with pyRecursionRemaining := (rt66).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt15 rt19 rt20 rt22 rt26 rt27 rt28 rt29 rt32 rt33 rt35 rt39 rt40 rt41 rt42 rt43 rt45 rt49 rt50 rt51 rt53 rt57 rt58 rt61 : Rt) (k_0 arg0 a2 a4 g7 a10 a12 call13 m16 self17 call18 a21 m23 self24 call25 a30 a34 m36 self37 call38 a44 m46 self47 call48 a52 m54 self55 call56 a59 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "window" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "unregister_callback" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt9) = .ok a12 rt11) →
    (methodParts (a10) (rt11) = .ok none (rt11)) →
    (isFunction (a10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "close" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.isTrue ctx (a30) (rt29) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.getMethod ctx (a34) "close" (rt33) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) []) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "color" (.none) (rt39) = .ok () rt40) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt40) = .ok () rt41) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "close" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt49) = .ok () rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.getMethod ctx (a52) "destroy" (rt51) = .ok (m54, self55) rt53) →
    (methodParts (m54) (rt53) = .ok none (rt53)) →
    (isFunction (m54) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) []) [] (rt53) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.isTrue ctx (a59) (rt58) = .ok false rt61) →
    ∀ fuel : Nat, evalFrame P om (fuel + 67) f none rt = .ok (.none) { rt61 with pyRecursionRemaining := (rt61).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt15 rt19 rt20 rt22 rt26 rt27 rt28 rt29 rt32 rt33 rt34 rt35 rt37 rt41 rt42 rt43 rt45 rt49 rt50 rt53 rt54 rt58 : Rt) (k_0 arg0 a2 a4 g7 a10 a12 call13 m16 self17 call18 a21 m23 self24 call25 a30 a36 m38 self39 call40 a44 m46 self47 call48 a51 m55 self56 call57 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "window" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "unregister_callback" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt9) = .ok a12 rt11) →
    (methodParts (a10) (rt11) = .ok none (rt11)) →
    (isFunction (a10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "close" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.isTrue ctx (a30) (rt29) = .ok false rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt33) = .ok () rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "close" (rt35) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) []) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "destroy" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt49) = .ok a51 rt50) →
    (∀ ctx, om.isTrue ctx (a51) (rt50) = .ok true rt53) →
    (∀ ctx, om.getMethod ctx (arg0) "close_hook" (rt53) = .ok (m55, self56) rt54) →
    (methodParts (m55) (rt54) = .ok none (rt54)) →
    (isFunction (m55) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m55) (withSelf (self56) []) [] (rt54) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 63) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt11 rt14 rt15 rt19 rt20 rt22 rt26 rt27 rt28 rt29 rt32 rt33 rt34 rt35 rt37 rt41 rt42 rt43 rt45 rt49 rt50 rt53 : Rt) (k_0 arg0 a2 a4 g7 a10 a12 call13 m16 self17 call18 a21 m23 self24 call25 a30 a36 m38 self39 call40 a44 m46 self47 call48 a51 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow__close_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "io" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "filename" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "window" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "unregister_callback" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "postwindowsmenu" (rt9) = .ok a12 rt11) →
    (methodParts (a10) (rt11) = .ok none (rt11)) →
    (isFunction (a10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "unload_extensions" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "io" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "close" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "io" (.none) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "undo" (.none) (rt27) = .ok () rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "color" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.isTrue ctx (a30) (rt29) = .ok false rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "text" (.none) (rt32) = .ok () rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "tkinter_vars" (.none) (rt33) = .ok () rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "per" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "close" (rt35) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) []) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "per" (.none) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "top" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.getMethod ctx (a44) "destroy" (rt43) = .ok (m46, self47) rt45) →
    (methodParts (m46) (rt45) = .ok none (rt45)) →
    (isFunction (m46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) []) [] (rt45) = .ok call48 rt49) →
    (rt49.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "close_hook" (rt49) = .ok a51 rt50) →
    (∀ ctx, om.isTrue ctx (a51) (rt50) = .ok false rt53) →
    ∀ fuel : Nat, evalFrame P om (fuel + 58) f none rt = .ok (.none) { rt53 with pyRecursionRemaining := (rt53).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow__close_wp : w17bf_Lib_idlelib_editor_py_EditorWindow__close_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow__close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_code : Code :=
{
  name := "unload_extensions"
  qualname := "EditorWindow.unload_extensions"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "close"]
  names := #["list", "extensions", "values", "hasattr", "close"]
  localsplusnames := #["self", "ins"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt14 rt15 rt17 rt18 rt19 : Rt) (g1 arg0 a4 m6 self7 call8 call10 it12 idx13 mp16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "extensions" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "values" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g1) (rt9) = .ok none (rt9)) →
    (isFunction (g1) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call10) : RM (List Val)) (rt11) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    (mkDict (rt15) = .ok mp16 rt17) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp16) : RM Unit) (rt17) = .ok () rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "extensions" (mp16) (rt18) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt14 rt17 rt19 rt21 rt23 rt24 rt28 rt29 rt31 rt32 rt33 : Rt) (g1 arg0 a4 m6 self7 call8 call10 it12 idx13 item15 idx16 g18 call20 m25 self26 call27 mp30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "extensions" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "values" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g1) (rt9) = .ok none (rt9)) →
    (isFunction (g1) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call10) : RM (List Val)) (rt11) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok (some (item15, idx16)) rt17) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "hasattr" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g18) (rt19) = .ok none (rt19)) →
    (isFunction (g18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [item15, .str "close"]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call20) (rt21) = .ok true rt23) →
    (∀ ctx, om.getMethod ctx (item15) "close" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ((rt28).pendingExc = .null) →
    (∀ e, (virtualNext e (it12) (idx16) : RM (Option (Val × Val))) (rt28) = .ok none rt29) →
    (mkDict (rt29) = .ok mp30 rt31) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp30) : RM Unit) (rt31) = .ok () rt32) →
    (∀ ctx, om.setAttr ctx (arg0) "extensions" (mp30) (rt32) = .ok () rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt11 rt14 rt17 rt19 rt21 rt23 rt24 rt26 rt27 rt28 : Rt) (g1 arg0 a4 m6 self7 call8 call10 it12 idx13 item15 idx16 g18 call20 mp25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "extensions" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "values" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g1) (rt9) = .ok none (rt9)) →
    (isFunction (g1) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call10) : RM (List Val)) (rt11) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok (some (item15, idx16)) rt17) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "hasattr" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g18) (rt19) = .ok none (rt19)) →
    (isFunction (g18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [item15, .str "close"]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call20) (rt21) = .ok false rt23) →
    ((rt23).pendingExc = .null) →
    (∀ e, (virtualNext e (it12) (idx16) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    (mkDict (rt24) = .ok mp25 rt26) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp25) : RM Unit) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "extensions" (mp25) (rt27) = .ok () rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_code : Code :=
{
  name := "load_standard_extensions"
  qualname := "EditorWindow.load_standard_extensions"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Failed to load extension"]
  names := #["get_standard_extension_names", "load_extension", "print", "repr", "traceback", "print_exc"]
  localsplusnames := #["self", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 74 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[151, 17, 46, 4, 174, 44, 65, 29, 7]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_standard_extension_names" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 : Rt) (arg0 m2 self3 call4 it6 idx7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_standard_extension_names" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt12 rt16 rt17 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 m13 self14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_standard_extension_names" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "load_extension" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [item9]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ((rt16).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_code (k_2 : Val) : Code :=
{
  name := "get_selection_indices"
  qualname := "EditorWindow.get_selection_indices"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "sel.first", .str "sel.last", k_2]
  names := #["text", "index", "TclError"]
  localsplusnames := #["self", "first", "last"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 56, 60, 0, 188, 13, 65, 12, 3, 193, 11, 1, 65, 12, 3]
}

def w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt14 : Rt) (k_2 arg0 a2 m4 self5 call6 a9 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "index" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "sel.first"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "text" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "index" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.str "sel.last"]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.ref (rt14).heap.size) { { rt14 with heap := (rt14).heap.push (.tuple ([call6, call13] : List Val).toArray) } with pyRecursionRemaining := ({ rt14 with heap := (rt14).heap.push (.tuple ([call6, call13] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_2 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (k_2) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_2 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "text" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_wp : w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_spec := by
  unfold w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17bf-Lib-idlelib-configdialog-py-HelpFrame-update-help-changes"
    pyFile := "Lib/idlelib/configdialog.py"
    pyFns := ["HelpFrame.update_help_changes"]
    statement := "Certified bytecode WP with E37 blind external spec (10/11 non-trivial mutants killed, 3 paths, sha256=bc34627f63437a65)."
    source := "Lib/idlelib/configdialog.py:HelpFrame.update_help_changes"
    status := .proven
    prop := ``w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_spec
    thm := some ``w17bf_Lib_idlelib_configdialog_py_HelpFrame_update_help_changes_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-configdialog-py-HelpFrame-load-helplist"
    pyFile := "Lib/idlelib/configdialog.py"
    pyFns := ["HelpFrame.load_helplist"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=b4ab03affd5e0820)."
    source := "Lib/idlelib/configdialog.py:HelpFrame.load_helplist"
    status := .proven
    prop := ``w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_spec
    thm := some ``w17bf_Lib_idlelib_configdialog_py_HelpFrame_load_helplist_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-py-Debugger-run"
    pyFile := "Lib/idlelib/debugger.py"
    pyFns := ["Debugger.run"]
    statement := "Certified bytecode WP with E37 blind external spec (4/6 non-trivial mutants killed, 1 paths, sha256=29df50646168236d)."
    source := "Lib/idlelib/debugger.py:Debugger.run"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_py_Debugger_run_spec
    thm := some ``w17bf_Lib_idlelib_debugger_py_Debugger_run_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-py-Debugger-close"
    pyFile := "Lib/idlelib/debugger.py"
    pyFns := ["Debugger.close"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 7 paths, sha256=55c991ee7702231d)."
    source := "Lib/idlelib/debugger.py:Debugger.close"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_py_Debugger_close_spec
    thm := some ``w17bf_Lib_idlelib_debugger_py_Debugger_close_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-py-Debugger-sync-source-line"
    pyFile := "Lib/idlelib/debugger.py"
    pyFns := ["Debugger.sync_source_line"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=430a07bc79c8417c)."
    source := "Lib/idlelib/debugger.py:Debugger.sync_source_line"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_spec
    thm := some ``w17bf_Lib_idlelib_debugger_py_Debugger_sync_source_line_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-py-StackViewer-load-stack"
    pyFile := "Lib/idlelib/debugger.py"
    pyFns := ["StackViewer.load_stack"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 3 paths, sha256=ca54f041a6c68071)."
    source := "Lib/idlelib/debugger.py:StackViewer.load_stack"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_spec
    thm := some ``w17bf_Lib_idlelib_debugger_py_StackViewer_load_stack_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-py-NamespaceViewer-load-dict"
    pyFile := "Lib/idlelib/debugger.py"
    pyFns := ["NamespaceViewer.load_dict"]
    statement := "Certified bytecode WP with E37 blind external spec (12/16 non-trivial mutants killed, 2 paths, sha256=ef5831ccdcbe80b4)."
    source := "Lib/idlelib/debugger.py:NamespaceViewer.load_dict"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_spec
    thm := some ``w17bf_Lib_idlelib_debugger_py_NamespaceViewer_load_dict_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-GUIProxy-interaction"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["GUIProxy.interaction"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=9be4f03193a3293c)."
    source := "Lib/idlelib/debugger_r.py:GUIProxy.interaction"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_GUIProxy_interaction_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-FrameProxy---init--"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["FrameProxy.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=faeb840b48faaf68)."
    source := "Lib/idlelib/debugger_r.py:FrameProxy.__init__"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy___init___wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-FrameProxy--get-f-code"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["FrameProxy._get_f_code"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=60a0d0b5caf2aaeb)."
    source := "Lib/idlelib/debugger_r.py:FrameProxy._get_f_code"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_code_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-FrameProxy--get-f-globals"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["FrameProxy._get_f_globals"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f85094a226e26dfb)."
    source := "Lib/idlelib/debugger_r.py:FrameProxy._get_f_globals"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_globals_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-FrameProxy--get-f-locals"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["FrameProxy._get_f_locals"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f85094a226e26dfb)."
    source := "Lib/idlelib/debugger_r.py:FrameProxy._get_f_locals"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_FrameProxy__get_f_locals_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-DictProxy-keys"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["DictProxy.keys"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=2bd817645b374db1)."
    source := "Lib/idlelib/debugger_r.py:DictProxy.keys"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_DictProxy_keys_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-DictProxy---getitem--"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["DictProxy.__getitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=af7dbeff3ce2a460)."
    source := "Lib/idlelib/debugger_r.py:DictProxy.__getitem__"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_DictProxy___getitem___wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-IdbProxy-run"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["IdbProxy.run"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=12aebfd06893c75b)."
    source := "Lib/idlelib/debugger_r.py:IdbProxy.run"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_IdbProxy_run_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-start-remote-debugger"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["start_remote_debugger"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=6dbb5e977ab6cc58)."
    source := "Lib/idlelib/debugger_r.py:start_remote_debugger"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_start_remote_debugger_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-debugger-r-py-close-subprocess-debugger"
    pyFile := "Lib/idlelib/debugger_r.py"
    pyFns := ["close_subprocess_debugger"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=11e6fe1e1153771f)."
    source := "Lib/idlelib/debugger_r.py:close_subprocess_debugger"
    status := .proven
    prop := ``w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_spec
    thm := some ``w17bf_Lib_idlelib_debugger_r_py_close_subprocess_debugger_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-dynoption-py-DynOptionMenu-SetMenu"
    pyFile := "Lib/idlelib/dynoption.py"
    pyFns := ["DynOptionMenu.SetMenu"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 5 paths, sha256=e913652d33de9077)."
    source := "Lib/idlelib/dynoption.py:DynOptionMenu.SetMenu"
    status := .proven
    prop := ``w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_spec
    thm := some ``w17bf_Lib_idlelib_dynoption_py_DynOptionMenu_SetMenu_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-rmenu-check-copy"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.rmenu_check_copy"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 4 paths, sha256=d602d145cc51ad48)."
    source := "Lib/idlelib/editor.py:EditorWindow.rmenu_check_copy"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_copy_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-rmenu-check-paste"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.rmenu_check_paste"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=b63ebe61fb48b48b)."
    source := "Lib/idlelib/editor.py:EditorWindow.rmenu_check_paste"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_rmenu_check_paste_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-open-module"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.open_module"]
    statement := "Certified bytecode WP with E37 blind external spec (4/8 non-trivial mutants killed, 7 paths, sha256=a41d4ff6571a1bd4)."
    source := "Lib/idlelib/editor.py:EditorWindow.open_module"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_open_module_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-ispythonsource"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.ispythonsource"]
    statement := "Certified bytecode WP with E37 blind external spec (8/10 non-trivial mutants killed, 6 paths, sha256=cafef5fd8637ad18)."
    source := "Lib/idlelib/editor.py:EditorWindow.ispythonsource"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_ispythonsource_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow--addcolorizer"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow._addcolorizer"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 6 paths, sha256=544c5fa7f3f084d9)."
    source := "Lib/idlelib/editor.py:EditorWindow._addcolorizer"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow__addcolorizer_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-update-cursor-blink"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.update_cursor_blink"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 3 paths, sha256=51414f0786ecf672)."
    source := "Lib/idlelib/editor.py:EditorWindow.update_cursor_blink"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_update_cursor_blink_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-set-notabs-indentwidth"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.set_notabs_indentwidth"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=5cbea328c3d40536)."
    source := "Lib/idlelib/editor.py:EditorWindow.set_notabs_indentwidth"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_set_notabs_indentwidth_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-close"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.close"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=936fba109b1a9533)."
    source := "Lib/idlelib/editor.py:EditorWindow.close"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_close_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_close_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow--close"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow._close"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 9 paths, sha256=b41868bc053b4bbd)."
    source := "Lib/idlelib/editor.py:EditorWindow._close"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow__close_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow__close_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-unload-extensions"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.unload_extensions"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=3a4d1fb5b9246dcc)."
    source := "Lib/idlelib/editor.py:EditorWindow.unload_extensions"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_unload_extensions_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-load-standard-extensions"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.load_standard_extensions"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=974fb7dee4100c73)."
    source := "Lib/idlelib/editor.py:EditorWindow.load_standard_extensions"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_load_standard_extensions_wp },
  { id := "bytecode-wp-w17bf-Lib-idlelib-editor-py-EditorWindow-get-selection-indices"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow.get_selection_indices"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=5c135ac2752582ac)."
    source := "Lib/idlelib/editor.py:EditorWindow.get_selection_indices"
    status := .proven
    prop := ``w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_spec
    thm := some ``w17bf_Lib_idlelib_editor_py_EditorWindow_get_selection_indices_wp }
]

end PyLean.Bytecode.Wave17bf
