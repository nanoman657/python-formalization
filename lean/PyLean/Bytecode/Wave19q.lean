import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTacticExt

/-!
Wave 19 (Wave19q): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp_v3` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave19q

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w19q_Lib_tkinter___init___py_Misc_place_content_code (k_4 : Val) : Code :=
{
  name := "place_content"
  qualname := "Misc.place_content"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Returns a list of all the content widgets for which this widget is\nthe container.", .str "place", .str "content", .str "slaves", k_4]
  names := #["tk", "call", "_w", "TclError", "info_patchlevel", "splitlist", "_nametowidget"]
  localsplusnames := #["self", "res", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 32 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .RAISE_VARARGS, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 132 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[131, 39, 65, 36, 0, 193, 6, 27, 66, 50, 4, 193, 36, 65, 8, 66, 47, 3, 194, 46, 1, 66, 47, 3]
}

def w19q_Lib_tkinter___init___py_Misc_place_content_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_4 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_place_content_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt10 rt12 rt16 rt19 rt20 : Rt) (k_4 arg0 a2 m4 self5 a7 call8 a11 m13 self14 call15 arg2 it17 idx18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_place_content_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "place", .str "content", a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "splitlist" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call8]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) ({ rt16 with heap := (rt16).heap.push (.list ([] : List Val).toArray) }) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.ref (rt16).heap.size) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Misc_place_content_wp : w19q_Lib_tkinter___init___py_Misc_place_content_spec := by
  unfold w19q_Lib_tkinter___init___py_Misc_place_content_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Misc_place_slaves_code : Code :=
{
  name := "place_slaves"
  qualname := "Misc.place_slaves"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Synonym for place_content().", .str "place", .str "slaves"]
  names := #["tk", "splitlist", "call", "_w", "_nametowidget"]
  localsplusnames := #["self", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 16 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[193, 3, 27, 65, 33, 4]
}

def w19q_Lib_tkinter___init___py_Misc_place_slaves_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_place_slaves_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt19 rt20 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 call13 call15 arg1 it17 idx18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_place_slaves_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "splitlist" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "place", .str "slaves", a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) ({ rt16 with heap := (rt16).heap.push (.list ([] : List Val).toArray) }) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.ref (rt16).heap.size) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt19 rt22 rt23 rt27 rt28 rt29 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 call13 call15 arg1 it17 idx18 item20 idx21 m24 self25 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_place_slaves_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "splitlist" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "place", .str "slaves", a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call15) : RM (List Val)) ({ rt16 with heap := (rt16).heap.push (.list ([] : List Val).toArray) }) = .ok [it17, idx18] rt19) →
    (∀ e, (virtualNext e (it17) (idx18) : RM (Option (Val × Val))) (rt19) = .ok (some (item20, idx21)) rt22) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_nametowidget" (rt22) = .ok (m24, self25) rt23) →
    (methodParts (m24) (rt23) = .ok none (rt23)) →
    (isFunction (m24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [item20]) [] (rt23) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ((listAppend (.ref (rt16).heap.size) (call26) : RM Unit) (rt27) = .ok () rt28) →
    ((rt28).pendingExc = .null) →
    (∀ e, (virtualNext e (it17) (idx21) : RM (Option (Val × Val))) (rt28) = .ok none rt29) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.ref (rt16).heap.size) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Misc_place_slaves_wp : w19q_Lib_tkinter___init___py_Misc_place_slaves_spec := by
  unfold w19q_Lib_tkinter___init___py_Misc_place_slaves_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Misc_grid_slaves_code (k_5 : Val) : Code :=
{
  name := "grid_slaves"
  qualname := "Misc.grid_slaves"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Synonym for grid_content().", .str "-row", .str "-column", .str "grid", .str "slaves", k_5]
  names := #["tk", "splitlist", "call", "_w", "_nametowidget"]
  localsplusnames := #["self", "row", "column", "args", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 4 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 64 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[193, 43, 27, 66, 9, 4]
}

def w19q_Lib_tkinter___init___py_Misc_grid_slaves_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_grid_slaves_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (3 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (∀ ctx, om.binaryOp ctx 0 (k_5) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "-row", arg1] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 12 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 rt21 rt22 : Rt) (k_5 arg1 arg2 arg0 a2 m4 self5 a7 m9 self10 a12 res13 call15 call17 arg4 it19 idx20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_grid_slaves_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    (3 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "splitlist" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt11).heap.size) (k_5) ({ rt11 with heap := (rt11).heap.push (.tuple ([.str "grid", .str "slaves", a12] : List Val).toArray) }) = .ok res13 rt14) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m4) (rt16) = .ok none (rt16)) →
    (isFunction (m4) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call17) : RM (List Val)) ({ rt18 with heap := (rt18).heap.push (.list ([] : List Val).toArray) }) = .ok [it19, idx20] rt21) →
    (∀ e, (virtualNext e (it19) (idx20) : RM (Option (Val × Val))) (rt21) = .ok none rt22) →
    (4 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.ref (rt18).heap.size) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 arg1 arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Misc_grid_slaves_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 35 } (ev1) (rt2)))

theorem w19q_Lib_tkinter___init___py_Misc_grid_slaves_wp : w19q_Lib_tkinter___init___py_Misc_grid_slaves_spec := by
  unfold w19q_Lib_tkinter___init___py_Misc_grid_slaves_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_XView_xview_code : Code :=
{
  name := "xview"
  qualname := "XView.xview"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Query and change the horizontal position of the view.", .str "xview"]
  names := #["tk", "call", "_w", "_getdoubles"]
  localsplusnames := #["self", "args", "res"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_XView_xview_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_XView_xview_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (arg0 a2 a4 a6 arg1 intr8 callex10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_XView_xview_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (arg1) ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "xview"] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt7) = .ok intr8 rt9) →
    ((isExactTuple (intr8) : RM Bool) (rt9) = .ok true (rt9)) →
    ((isFunction (a4) : RM Bool) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.callDict ctx (a4) (intr8) (.null) (rt9) = .ok callex10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok true rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt18 : Rt) (arg0 a2 a4 a6 arg1 intr8 callex10 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_XView_xview_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (arg1) ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "xview"] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt7) = .ok intr8 rt9) →
    ((isExactTuple (intr8) : RM Bool) (rt9) = .ok true (rt9)) →
    ((isFunction (a4) : RM Bool) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.callDict ctx (a4) (intr8) (.null) (rt9) = .ok callex10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok false rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "_getdoubles" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [callex10]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_XView_xview_wp : w19q_Lib_tkinter___init___py_XView_xview_spec := by
  unfold w19q_Lib_tkinter___init___py_XView_xview_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_YView_yview_code : Code :=
{
  name := "yview"
  qualname := "YView.yview"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Query and change the vertical position of the view.", .str "yview"]
  names := #["tk", "call", "_w", "_getdoubles"]
  localsplusnames := #["self", "args", "res"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_YView_yview_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_YView_yview_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (arg0 a2 a4 a6 arg1 intr8 callex10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_YView_yview_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (arg1) ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "yview"] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt7) = .ok intr8 rt9) →
    ((isExactTuple (intr8) : RM Bool) (rt9) = .ok true (rt9)) →
    ((isFunction (a4) : RM Bool) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.callDict ctx (a4) (intr8) (.null) (rt9) = .ok callex10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok true rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 rt13 rt14 rt18 : Rt) (arg0 a2 a4 a6 arg1 intr8 callex10 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_YView_yview_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (arg1) ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "yview"] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt7) = .ok intr8 rt9) →
    ((isExactTuple (intr8) : RM Bool) (rt9) = .ok true (rt9)) →
    ((isFunction (a4) : RM Bool) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.callDict ctx (a4) (intr8) (.null) (rt9) = .ok callex10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok false rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "_getdoubles" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [callex10]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_YView_yview_wp : w19q_Lib_tkinter___init___py_YView_yview_spec := by
  unfold w19q_Lib_tkinter___init___py_YView_yview_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_code : Code :=
{
  name := "wm_iconphoto"
  qualname := "Wm.wm_iconphoto"
  flags := 201326599
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Sets the titlebar icon for this window based on the named photo\nimages passed through args. If default is True, this is applied to\nall future created toplevels as well.\n\nThe data in the images is taken as a snapshot at the time of\ninvocation. If the images are later changed, this is not reflected\nto the titlebar icons. Multiple images are accepted to allow\ndifferent images sizes to be provided. The window manager may scale\nprovided icons to an appropriate size.\n\nOn Windows, the images are packed into a Windows icon structure.\nThis will override an icon specified to wm_iconbitmap, and vice\nversa.\n\nOn X, the images are arranged into the _NET_WM_ICON X property,\nwhich most modern window managers support. An icon specified by\nwm_iconbitmap may exist simultaneously.\n\nOn Macintosh, this currently does nothing.", .str "wm", .str "iconphoto", .str "-default"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "default", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_LIST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (arg1 arg0 a4 a6 a8 arg2 intr10 callex12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "call" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.listExtend ctx (.ref (rt7).heap.size) (arg2) ({ rt7 with heap := (rt7).heap.push (.list ([.str "wm", .str "iconphoto", a8, .str "-default"] : List Val).toArray) }) = .ok () rt9) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt7).heap.size) (rt9) = .ok intr10 rt11) →
    ((isExactTuple (intr10) : RM Bool) (rt11) = .ok true (rt11)) →
    ((isFunction (a6) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.callDict ctx (a6) (intr10) (.null) (rt11) = .ok callex12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (arg1 arg0 a4 a6 a8 arg2 intr10 callex12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "call" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.listExtend ctx (.ref (rt7).heap.size) (arg2) ({ rt7 with heap := (rt7).heap.push (.list ([.str "wm", .str "iconphoto", a8] : List Val).toArray) }) = .ok () rt9) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt7).heap.size) (rt9) = .ok intr10 rt11) →
    ((isExactTuple (intr10) : RM Bool) (rt11) = .ok true (rt11)) →
    ((isFunction (a6) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.callDict ctx (a6) (intr10) (.null) (rt11) = .ok callex12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_wp : w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_spec := by
  unfold w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Canvas_coords_code : Code :=
{
  name := "coords"
  qualname := "Canvas.coords"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return a list of coordinates for the item given in ARGS.", .str "coords"]
  names := #["_flatten", "tk", "splitlist", "call", "_w", "getdouble"]
  localsplusnames := #["self", "args", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 32 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[193, 21, 37, 65, 61, 4]
}

def w19q_Lib_tkinter___init___py_Canvas_coords_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Canvas_coords_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_flatten" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt10 rt12 rt15 rt18 rt20 rt22 rt25 rt26 : Rt) (g1 arg1 call3 arg0 a6 m8 self9 a11 m13 self14 a16 res17 call19 call21 arg2 it23 idx24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Canvas_coords_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_flatten" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "splitlist" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt7) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "call" (rt10) = .ok (m13, self14) rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt12) = .ok a16 rt15) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt15).heap.size) (call3) ({ rt15 with heap := (rt15).heap.push (.tuple ([a16, .str "coords"] : List Val).toArray) }) = .ok res17 rt18) →
    (methodParts (m13) (rt18) = .ok none (rt18)) →
    (isFunction (m13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (methodParts (m8) (rt20) = .ok none (rt20)) →
    (isFunction (m8) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [call19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call21) : RM (List Val)) ({ rt22 with heap := (rt22).heap.push (.list ([] : List Val).toArray) }) = .ok [it23, idx24] rt25) →
    (∀ e, (virtualNext e (it23) (idx24) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.ref (rt22).heap.size) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Canvas_coords_wp : w19q_Lib_tkinter___init___py_Canvas_coords_spec := by
  unfold w19q_Lib_tkinter___init___py_Canvas_coords_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Text_edit_code : Code :=
{
  name := "edit"
  qualname := "Text.edit"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Internal method\n\nThis method controls the undo mechanism and\nthe modified flag. The exact behavior of the\ncommand depends on the option argument that\nfollows the edit argument. The following forms\nof the command are currently supported:\n\nedit_modified, edit_redo, edit_reset, edit_separator\nand edit_undo\n\n", .str "edit"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_Text_edit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_edit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 : Rt) (arg0 a2 a4 a6 arg1 intr8 callex10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_edit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (arg1) ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "edit"] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt7) = .ok intr8 rt9) →
    ((isExactTuple (intr8) : RM Bool) (rt9) = .ok true (rt9)) →
    ((isFunction (a4) : RM Bool) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.callDict ctx (a4) (intr8) (.null) (rt9) = .ok callex10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (callex10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Text_edit_wp : w19q_Lib_tkinter___init___py_Text_edit_spec := by
  unfold w19q_Lib_tkinter___init___py_Text_edit_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Text_image_create_code : Code :=
{
  name := "image_create"
  qualname := "Text.image_create"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Create an embedded image at INDEX.", .str "image", .str "create"]
  names := #["tk", "call", "_w", "_options"]
  localsplusnames := #["self", "index", "cnf", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_Text_image_create_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_image_create_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt11 rt12 rt14 rt16 : Rt) (arg0 a2 a4 a6 arg1 m8 self9 arg2 arg3 call10 intr13 callex15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_image_create_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (arg0) "_options" ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "image", .str "create", arg1] : List Val).toArray) }) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg2, arg3]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (call10) (rt11) = .ok () rt12) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt12) = .ok intr13 rt14) →
    ((isExactTuple (intr13) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (a4) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (a4) (intr13) (.null) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (callex15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Text_image_create_wp : w19q_Lib_tkinter___init___py_Text_image_create_spec := by
  unfold w19q_Lib_tkinter___init___py_Text_image_create_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Text_peer_create_code : Code :=
{
  name := "peer_create"
  qualname := "Text.peer_create"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Creates a peer text widget with the given newPathName, and any\noptional standard configuration options. By default the peer will\nhave the same start and end line as the parent widget, but\nthese can be overridden with the standard configuration options.", .str "peer", .str "create"]
  names := #["tk", "call", "_w", "_options"]
  localsplusnames := #["self", "newPathName", "cnf", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_Text_peer_create_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_peer_create_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt11 rt12 rt14 rt16 : Rt) (arg0 a2 a4 a6 arg1 m8 self9 arg2 arg3 call10 intr13 callex15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_peer_create_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (arg0) "_options" ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "peer", .str "create", arg1] : List Val).toArray) }) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg2, arg3]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (call10) (rt11) = .ok () rt12) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt12) = .ok intr13 rt14) →
    ((isExactTuple (intr13) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (a4) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (a4) (intr13) (.null) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Text_peer_create_wp : w19q_Lib_tkinter___init___py_Text_peer_create_spec := by
  unfold w19q_Lib_tkinter___init___py_Text_peer_create_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_Text_replace_code : Code :=
{
  name := "replace"
  qualname := "Text.replace"
  flags := 201326599
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Replaces the range of characters between index1 and index2 with\nthe given characters and tags specified by args.\n\nSee the method insert for some more information about args, and the\nmethod delete for information about the indices.", .str "replace"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "index1", "index2", "chars", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_LIST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_Text_replace_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_replace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 : Rt) (arg0 a2 a4 a6 arg1 arg2 arg3 arg4 intr8 callex10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_Text_replace_code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "call" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (arg4) ({ rt5 with heap := (rt5).heap.push (.list ([a6, .str "replace", arg1, arg2, arg3] : List Val).toArray) }) = .ok () rt7) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt7) = .ok intr8 rt9) →
    ((isExactTuple (intr8) : RM Bool) (rt9) = .ok true (rt9)) →
    ((isFunction (a4) : RM Bool) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.callDict ctx (a4) (intr8) (.null) (rt9) = .ok callex10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_Text_replace_wp : w19q_Lib_tkinter___init___py_Text_replace_spec := by
  unfold w19q_Lib_tkinter___init___py_Text_replace_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py__setit___call___code : Code :=
{
  name := "__call__"
  qualname := "_setit.__call__"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["_setit__var", "set", "_setit__value", "_setit__callback"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py__setit___call___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py__setit___call___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__var" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt10 : Rt) (arg0 a2 m4 self5 a7 call8 a11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py__setit___call___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__var" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "set" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__value" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__callback" (rt9) = .ok a11 rt10) →
    ((a11 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (arg0 a2 m4 self5 a7 call8 a11 a13 a15 arg1 intr17 callex19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py__setit___call___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__var" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "set" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__value" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__callback" (rt9) = .ok a11 rt10) →
    ((a11 : Val) ≠ Val.none) →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__callback" (rt10) = .ok a13 rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_setit__value" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.listExtend ctx (.ref (rt14).heap.size) (arg1) ({ rt14 with heap := (rt14).heap.push (.list ([a15] : List Val).toArray) }) = .ok () rt16) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt14).heap.size) (rt16) = .ok intr17 rt18) →
    ((isExactTuple (intr17) : RM Bool) (rt18) = .ok true (rt18)) →
    ((isFunction (a13) : RM Bool) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.callDict ctx (a13) (intr17) (.null) (rt18) = .ok callex19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py__setit___call___wp : w19q_Lib_tkinter___init___py__setit___call___spec := by
  unfold w19q_Lib_tkinter___init___py__setit___call___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_PhotoImage___init___code : Code :=
{
  name := "__init__"
  qualname := "PhotoImage.__init__"
  flags := 201326603
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Create an image with NAME.\n\nValid option names: data, format, file, gamma, height, palette,\nwidth.", .str "photo"]
  names := #["Image", "__init__"]
  localsplusnames := #["self", "name", "cnf", "master", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 5 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_PhotoImage___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Image" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt8 rt10 : Rt) (g1 a4 arg0 arg1 arg2 arg3 mp5 arg4 callex9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage___init___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Image" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "__init__" (rt2) = .ok a4 rt3) →
    (mkDict ({ rt3 with heap := (rt3).heap.push (.tuple ([arg0, .str "photo", arg1, arg2, arg3] : List Val).toArray) }) = .ok mp5 rt6) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp5) : RM Unit) (rt6) = .ok () rt7) →
    (∀ ctx, om.dictMerge ctx (mp5) (arg4) (rt7) = .ok none rt8) →
    ((isExactTuple (.ref (rt3).heap.size) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (a4) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (a4) (.ref (rt3).heap.size) (mp5) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_PhotoImage___init___wp : w19q_Lib_tkinter___init___py_PhotoImage___init___spec := by
  unfold w19q_Lib_tkinter___init___py_PhotoImage___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_code : Code :=
{
  name := "copy_replace"
  qualname := "PhotoImage.copy_replace"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 6
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Copy a region from the source image (which must be a PhotoImage) to\nthis image, possibly with pixel zooming and/or subsampling.  If no\noptions are specified, this command copies the whole of the source\nimage into this image, starting at coordinates (0, 0).\n\nThe FROM_COORDS option specifies a rectangular sub-region of the\nsource image to be copied. It must be a tuple or a list of 1 to 4\nintegers (x1, y1, x2, y2).  (x1, y1) and (x2, y2) specify diagonally\nopposite corners of the rectangle.  If x2 and y2 are not specified,\nthe default value is the bottom-right corner of the source image.\nThe pixels copied will include the left and top edges of the\nspecified rectangle but not the bottom or right edges.  If the\nFROM_COORDS option is not given, the default is the whole source\nimage.\n\nThe TO option specifies a rectangular sub-region of the destination\nimage to be affected.  It must be a tuple or a list of 1 to 4\nintegers (x1, y1, x2, y2).  (x1, y1) and (x2, y2) specify diagonally\nopposite corners of the rectangle.  If x2 and y2 are not specified,\nthe default value is (x1,y1) plus the size of the source region\n(after subsampling and zooming, if specified).  If x2 and y2 are\nspecified, the source region will be replicated if necessary to fill\nthe destination region in a tiled fashion.\n\nIf SHRINK is true, the size of the destination image should be\nreduced, if necessary, so that the region being copied into is at\nthe bottom-right corner of the image.\n\nIf SUBSAMPLE or ZOOM are specified, the image is transformed as in\nthe subsample() or zoom() methods.  The value must be a single\ninteger or a pair of integers.\n\nThe COMPOSITINGRULE option specifies how transparent pixels in the\nsource image are combined with the destination image.  When a\ncompositing rule of 'overlay' is set, the old contents of the\ndestination image are visible, as if the source image were printed\non a piece of transparent film and placed over the top of the\ndestination.  When a compositing rule of 'set' is set, the old\ncontents of the destination image are discarded and the source image\nis used as-is.  The default compositing rule is 'overlay'.\n", .str "-from", .str "-to", .str "-shrink", .str "-zoom", .str "-subsample", .str "-compositingrule", .str "copy"]
  names := #["extend", "append", "isinstance", "tuple", "list", "tk", "call", "name"]
  localsplusnames := #["self", "sourceImage", "from_coords", "to", "shrink", "zoom", "subsample", "compositingrule", "options"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NONE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .POP_JUMP_IF_NONE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (8 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "extend" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 9 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (arg2 arg3 arg4 arg5 arg6 arg7 arg0 a6 a8 a10 arg1 intr12 callex14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_code) →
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
    (8 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg4) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok false rt2) →
    ((arg5 : Val) = Val.none) →
    ((arg6 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg7) (rt2) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (a6) "call" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.listExtend ctx (.ref (rt9).heap.size) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ rt9 with heap := (rt9).heap.push (.list ([a10, .str "copy", arg1] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt9).heap.size) (rt11) = .ok intr12 rt13) →
    ((isExactTuple (intr12) : RM Bool) (rt13) = .ok true (rt13)) →
    ((isFunction (a8) : RM Bool) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.callDict ctx (a8) (intr12) (.null) (rt13) = .ok callex14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg3 arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (8 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg4) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 55 } (ev1) (rt2)))

theorem w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_wp : w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_spec := by
  unfold w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_PhotoImage_read_code (k_5 : Val) (k_6 : Val) : Code :=
{
  name := "read"
  qualname := "PhotoImage.read"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 3
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Reads image data from the file named FILENAME into the image.\n\nThe FORMAT option specifies the format of the image data in the\nfile.\n\nThe FROM_COORDS option specifies a rectangular sub-region of the image\nfile data to be copied to the destination image.  It must be a tuple\nor a list of 1 to 4 integers (x1, y1, x2, y2).  (x1, y1) and\n(x2, y2) specify diagonally opposite corners of the rectangle.  If\nx2 and y2 are not specified, the default value is the bottom-right\ncorner of the source image.  The default, if this option is not\nspecified, is the whole of the image in the image file.\n\nThe TO option specifies the coordinates of the top-left corner of\nthe region of the image into which data from filename are to be\nread.  The default is (0, 0).\n\nIf SHRINK is true, the size of the destination image will be\nreduced, if necessary, so that the region into which the image file\ndata are read is at the bottom-right corner of the image.\n", .str "-format", .str "-from", .str "-to", .str "read", k_5, k_6]
  names := #["tk", "call", "name"]
  localsplusnames := #["self", "filename", "format", "from_coords", "to", "shrink", "options"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_PhotoImage_read_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_6 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_read_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (6 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (∀ ctx, om.binaryOp ctx 13 (k_5) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "-format", arg2] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 12 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (k_5 k_6 arg2 arg3 arg5 arg4 arg0 a4 a6 a8 arg1 intr10 callex12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_read_code k_5 k_6) →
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
    (6 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ((arg4 : Val) = Val.none) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "call" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.listExtend ctx (.ref (rt7).heap.size) (k_5) ({ rt7 with heap := (rt7).heap.push (.list ([a8, .str "read", arg1] : List Val).toArray) }) = .ok () rt9) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt7).heap.size) (rt9) = .ok intr10 rt11) →
    ((isExactTuple (intr10) : RM Bool) (rt11) = .ok true (rt11)) →
    ((isFunction (a6) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.callDict ctx (a6) (intr10) (.null) (rt11) = .ok callex12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_6 arg2 arg3 arg5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_read_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[5]? = some arg5 →
    (6 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 37 } (ev1) (rt2)))

theorem w19q_Lib_tkinter___init___py_PhotoImage_read_wp : w19q_Lib_tkinter___init___py_PhotoImage_read_spec := by
  unfold w19q_Lib_tkinter___init___py_PhotoImage_read_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_PhotoImage_write_code (k_5 : Val) (k_6 : Val) : Code :=
{
  name := "write"
  qualname := "PhotoImage.write"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 2
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Writes image data from the image to a file named FILENAME.\n\nThe FORMAT option specifies the name of the image file format\nhandler to be used to write the data to the file.  If this option\nis not given, the format is guessed from the file extension.\n\nThe FROM_COORDS option specifies a rectangular region of the image\nto be written to the image file.  It must be a tuple or a list of 1\nto 4 integers (x1, y1, x2, y2).  If only x1 and y1 are specified,\nthe region extends from (x1,y1) to the bottom-right corner of the\nimage.  If all four coordinates are given, they specify diagonally\nopposite corners of the rectangular region.  The default, if this\noption is not given, is the whole image.\n\nIf BACKGROUND is specified, the data will not contain any\ntransparency information.  In all transparent pixels the color will\nbe replaced by the specified color.\n\nIf GRAYSCALE is true, the data will not contain color information.\nAll pixel data will be transformed into grayscale.\n", .str "-format", .str "-from", .str "-background", .str "write", k_5, k_6]
  names := #["tk", "call", "name"]
  localsplusnames := #["self", "filename", "format", "from_coords", "background", "grayscale", "options"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_PhotoImage_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_6 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_write_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (6 < f.fast.size) →
    ((arg2 : Val) ≠ Val.none) →
    (∀ ctx, om.binaryOp ctx 13 (k_5) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "-format", arg2] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 12 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 : Rt) (k_5 k_6 arg2 arg3 arg5 arg4 arg0 a4 a6 a8 arg1 intr10 callex12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_write_code k_5 k_6) →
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
    (6 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ((arg4 : Val) = Val.none) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "call" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.listExtend ctx (.ref (rt7).heap.size) (k_5) ({ rt7 with heap := (rt7).heap.push (.list ([a8, .str "write", arg1] : List Val).toArray) }) = .ok () rt9) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt7).heap.size) (rt9) = .ok intr10 rt11) →
    ((isExactTuple (intr10) : RM Bool) (rt11) = .ok true (rt11)) →
    ((isFunction (a6) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.callDict ctx (a6) (intr10) (.null) (rt11) = .ok callex12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_6 arg2 arg3 arg5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_write_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[5]? = some arg5 →
    (6 < f.fast.size) →
    ((arg2 : Val) = Val.none) →
    ((arg3 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg5) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 37 } (ev1) (rt2)))

theorem w19q_Lib_tkinter___init___py_PhotoImage_write_wp : w19q_Lib_tkinter___init___py_PhotoImage_write_spec := by
  unfold w19q_Lib_tkinter___init___py_PhotoImage_write_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_PhotoImage_data_code (k_6 : Val) (k_7 : Val) : Code :=
{
  name := "data"
  qualname := "PhotoImage.data"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 3
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Returns image data.\n\nThe FORMAT option specifies the name of the image file format\nhandler to be used.  If this option is not given, this method uses\na format that consists of a tuple (one element per row) of strings\ncontaining space-separated (one element per pixel/column) colors\nin “#RRGGBB” format (where RR is a pair of hexadecimal digits for\nthe red channel, GG for green, and BB for blue).\n\nThe FROM_COORDS option specifies a rectangular region of the image\nto be returned.  It must be a tuple or a list of 1 to 4 integers\n(x1, y1, x2, y2).  If only x1 and y1 are specified, the region\nextends from (x1,y1) to the bottom-right corner of the image.  If\nall four coordinates are given, they specify diagonally opposite\ncorners of the rectangular region, including (x1, y1) and excluding\n(x2, y2).  The default, if this option is not given, is the whole\nimage.\n\nIf BACKGROUND is specified, the data will not contain any\ntransparency information.  In all transparent pixels the color will\nbe replaced by the specified color.\n\nIf GRAYSCALE is true, the data will not contain color information.\nAll pixel data will be transformed into grayscale.\n", .str "-format", .str "-from", .str "-background", .str "data", .str "latin1", k_6, k_7]
  names := #["tk", "call", "name", "isinstance", "str", "splitlist", "bytes"]
  localsplusnames := #["self", "format", "from_coords", "background", "grayscale", "options", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 7 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_PhotoImage_data_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 k_7 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_data_code k_6 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (5 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (∀ ctx, om.binaryOp ctx 13 (k_6) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([.str "-format", arg1] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 12 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 : Rt) (k_6 k_7 arg1 arg2 arg4 arg3 arg0 a4 a6 a8 intr10 callex12 g14 g16 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_data_code k_6 k_7) →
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
    ((arg1 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ((arg3 : Val) = Val.none) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "call" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.listExtend ctx (.ref (rt7).heap.size) (k_6) ({ rt7 with heap := (rt7).heap.push (.list ([a8, .str "data"] : List Val).toArray) }) = .ok () rt9) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt7).heap.size) (rt9) = .ok intr10 rt11) →
    ((isExactTuple (intr10) : RM Bool) (rt11) = .ok true (rt11)) →
    ((isFunction (a6) : RM Bool) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.callDict ctx (a6) (intr10) (.null) (rt11) = .ok callex12 rt13) →
    (rt13.pendingExc = .null) →
    (6 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "isinstance" r = .ok g14 { r with rt := rt15 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "str" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g14) (rt17) = .ok none (rt17)) →
    (isFunction (g14) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [callex12, g16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok false rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (callex12) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 k_7 arg1 arg2 arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_PhotoImage_data_code k_6 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    (5 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    ((arg2 : Val) = Val.none) →
    (∀ ctx, om.isTrue ctx (arg4) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 37 } (ev1) (rt2)))

theorem w19q_Lib_tkinter___init___py_PhotoImage_data_wp : w19q_Lib_tkinter___init___py_PhotoImage_data_spec := by
  unfold w19q_Lib_tkinter___init___py_PhotoImage_data_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter___init___py_BitmapImage___init___code : Code :=
{
  name := "__init__"
  qualname := "BitmapImage.__init__"
  flags := 201326603
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Create a bitmap with NAME.\n\nValid option names: background, data, file, foreground, maskdata, maskfile.", .str "bitmap"]
  names := #["Image", "__init__"]
  localsplusnames := #["self", "name", "cnf", "master", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 5 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter___init___py_BitmapImage___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_BitmapImage___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Image" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt8 rt10 : Rt) (g1 a4 arg0 arg1 arg2 arg3 mp5 arg4 callex9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter___init___py_BitmapImage___init___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Image" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "__init__" (rt2) = .ok a4 rt3) →
    (mkDict ({ rt3 with heap := (rt3).heap.push (.tuple ([arg0, .str "bitmap", arg1, arg2, arg3] : List Val).toArray) }) = .ok mp5 rt6) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp5) : RM Unit) (rt6) = .ok () rt7) →
    (∀ ctx, om.dictMerge ctx (mp5) (arg4) (rt7) = .ok none rt8) →
    ((isExactTuple (.ref (rt3).heap.size) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (a4) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (a4) (.ref (rt3).heap.size) (mp5) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter___init___py_BitmapImage___init___wp : w19q_Lib_tkinter___init___py_BitmapImage___init___spec := by
  unfold w19q_Lib_tkinter___init___py_BitmapImage___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_colorchooser_py_askcolor_code (k_2 : Val) : Code :=
{
  name := "askcolor"
  qualname := "askcolor"
  flags := 67108875
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Display dialog window for selection of a color.\n\nConvenience wrapper for the Chooser class.  Displays the color\nchooser dialog with color as the initial value.\n", .str "initialcolor", k_2]
  names := #["copy", "Chooser", "show"]
  localsplusnames := #["color", "options"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_colorchooser_py_askcolor_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_colorchooser_py_askcolor_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt10 rt12 rt13 rt14 rt16 rt17 rt21 : Rt) (k_2 arg0 arg1 m4 self5 call6 g9 mp11 callex15 m18 self19 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_colorchooser_py_askcolor_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg1) "copy" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setItem ctx (call6) (.str "initialcolor") (arg0) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Chooser" r = .ok g9 { r with rt := rt10 }) →
    (mkDict (rt10) = .ok mp11 rt12) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp11) : RM Unit) (rt12) = .ok () rt13) →
    (∀ ctx, om.dictMerge ctx (mp11) (call6) (rt13) = .ok none rt14) →
    ((isExactTuple (k_2) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (g9) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (g9) (k_2) (mp11) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex15) "show" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) []) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call20) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt8 rt10 rt11 rt15 : Rt) (k_2 arg0 g3 mp5 arg1 callex9 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_colorchooser_py_askcolor_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Chooser" r = .ok g3 { r with rt := rt4 }) →
    (mkDict (rt4) = .ok mp5 rt6) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp5) : RM Unit) (rt6) = .ok () rt7) →
    (∀ ctx, om.dictMerge ctx (mp5) (arg1) (rt7) = .ok none rt8) →
    ((isExactTuple (k_2) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (g3) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (g3) (k_2) (mp5) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex9) "show" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_colorchooser_py_askcolor_wp : w19q_Lib_tkinter_colorchooser_py_askcolor_spec := by
  unfold w19q_Lib_tkinter_colorchooser_py_askcolor_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_dialog_py_Dialog___init___code : Code :=
{
  name := "__init__"
  qualname := "Dialog.__init__"
  flags := 134217739
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "__dialog__", .str "tk_dialog", .str "title", .str "text", .str "bitmap", .str "default", .str "strings"]
  names := #["_cnfmerge", "widgetName", "_setup", "tk", "getint", "call", "_w", "num", "Widget", "destroy", "TclError"]
  localsplusnames := #["self", "master", "cnf", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 4 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 6 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[194, 21, 22, 66, 45, 0, 194, 45, 11, 66, 60, 3, 194, 59, 1, 66, 60, 3]
}

def w19q_Lib_tkinter_dialog_py_Dialog___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_dialog_py_Dialog___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_cnfmerge" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt10 rt11 rt13 rt16 rt18 rt20 rt23 rt25 rt27 rt29 rt31 rt32 rt34 rt36 rt38 rt39 rt41 rt42 rt45 : Rt) (g1 arg2 arg3 call3 arg0 m7 self8 arg1 call9 a12 m14 self15 a17 a19 a21 res22 res24 res26 res28 res30 intr33 callex35 call37 g40 a43 call44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_dialog_py_Dialog___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_cnfmerge" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) ({ rt2 with heap := (rt2).heap.push (.tuple ([arg2, arg3] : List Val).toArray) }) = .ok none ({ rt2 with heap := (rt2).heap.push (.tuple ([arg2, arg3] : List Val).toArray) })) →
    (isFunction (g1) ({ rt2 with heap := (rt2).heap.push (.tuple ([arg2, arg3] : List Val).toArray) }) = .ok false ({ rt2 with heap := (rt2).heap.push (.tuple ([arg2, arg3] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.ref (rt2).heap.size]) [] ({ rt2 with heap := (rt2).heap.push (.tuple ([arg2, arg3] : List Val).toArray) }) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "widgetName" (.str "__dialog__") (rt4) = .ok () rt5) →
    (∀ ctx, om.getMethod ctx (arg0) "_setup" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, call3]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "getint" (rt11) = .ok (m14, self15) rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt13) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (a17) "call" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt18) = .ok a21 rt20) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "title") (rt20) = .ok res22 rt23) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "text") (rt23) = .ok res24 rt25) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "bitmap") (rt25) = .ok res26 rt27) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "default") (rt27) = .ok res28 rt29) →
    (∀ ctx, om.binaryOp ctx 26 (call3) (.str "strings") ({ rt29 with heap := (rt29).heap.push (.list ([.str "tk_dialog", a21, res22, res24, res26, res28] : List Val).toArray) }) = .ok res30 rt31) →
    (∀ ctx, om.listExtend ctx (.ref (rt29).heap.size) (res30) (rt31) = .ok () rt32) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt29).heap.size) (rt32) = .ok intr33 rt34) →
    ((isExactTuple (intr33) : RM Bool) (rt34) = .ok true (rt34)) →
    ((isFunction (a19) : RM Bool) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.callDict ctx (a19) (intr33) (.null) (rt34) = .ok callex35 rt36) →
    (rt36.pendingExc = .null) →
    (methodParts (m14) (rt36) = .ok none (rt36)) →
    (isFunction (m14) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [callex35]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "num" (call37) (rt38) = .ok () rt39) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "Widget" r = .ok g40 { r with rt := rt41 }) →
    (∀ ctx, om.getAttr ctx (g40) "destroy" (rt41) = .ok a43 rt42) →
    (methodParts (a43) (rt42) = .ok none (rt42)) →
    (isFunction (a43) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (a43) (withSelf (.null) [arg0]) [] (rt42) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 56) f none rt = .ok (.none) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_dialog_py_Dialog___init___wp : w19q_Lib_tkinter_dialog_py_Dialog___init___spec := by
  unfold w19q_Lib_tkinter_dialog_py_Dialog___init___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_dnd_py_DndHandler___del___code : Code :=
{
  name := "__del__"
  qualname := "DndHandler.__del__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["root", "_DndHandler__dnd", "AttributeError"]
  localsplusnames := #["self", "root"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DELETE_ATTR, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[154, 2, 32, 0, 160, 11, 47, 3, 174, 1, 47, 3]
}

def w19q_Lib_tkinter_dnd_py_DndHandler___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_dnd_py_DndHandler___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "root" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_dnd_py_DndHandler___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "root" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "root" (.none) (rt1) = .ok () rt3) →
    ((a2 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_dnd_py_DndHandler___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "root" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "root" (.none) (rt1) = .ok () rt3) →
    ((a2 : Val) ≠ Val.none) →
    (∀ ctx, om.delAttr ctx (a2) "_DndHandler__dnd" (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_dnd_py_DndHandler___del___wp : w19q_Lib_tkinter_dnd_py_DndHandler___del___spec := by
  unfold w19q_Lib_tkinter_dnd_py_DndHandler___del___spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_filedialog_py_Open__fixresult_code : Code :=
{
  name := "_fixresult"
  qualname := "Open._fixresult"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "string", .str "initialdir", .str "multiple"]
  names := #["isinstance", "tuple", "getattr", "os", "path", "split", "options", "tk", "wantobjects", "_fixresult", "splitlist", "_Dialog"]
  localsplusnames := #["self", "widget", "result", "r", "path", "file"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 104 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_FAST_AND_CLEAR, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[160, 24, 67, 48, 8]
}

def w19q_Lib_tkinter_filedialog_py_Open__fixresult_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_Open__fixresult_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt13 rt14 rt16 rt18 : Rt) (g1 arg2 g3 call5 g9 arg3 it11 idx12 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_Open__fixresult_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "tuple" r = .ok g9 { r with rt := rt10 }) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok [it11, idx12] rt13) →
    (∀ e, (virtualNext e (it11) (idx12) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    (3 < f.fast.size) →
    (methodParts (g9) (rt14) = .ok none (rt14)) →
    (isFunction (g9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.ref (rt10).heap.size]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call15) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt20 rt24 : Rt) (g1 arg2 g3 call5 arg1 a10 m12 self13 call14 g18 m21 self22 arg0 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_Open__fixresult_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg1) "tk" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "wantobjects" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok true rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_Dialog" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getMethod ctx (g18) "_fixresult" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [arg0, arg1, arg2]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_filedialog_py_Open__fixresult_wp : w19q_Lib_tkinter_filedialog_py_Open__fixresult_spec := by
  unfold w19q_Lib_tkinter_filedialog_py_Open__fixresult_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_filedialog_py_askopenfilenames_code (k_2 : Val) : Code :=
{
  name := "askopenfilenames"
  qualname := "askopenfilenames"
  flags := 67108875
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Ask for multiple filenames to open\n\nReturns a list of filenames or empty list if\ncancel button selected\n", .str "multiple", k_2]
  names := #["Open", "show"]
  localsplusnames := #["options"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_filedialog_py_askopenfilenames_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfilenames_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setItem ctx (arg0) (.str "multiple") (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 rt7 rt9 rt10 rt14 : Rt) (k_2 arg0 g2 mp4 callex8 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfilenames_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setItem ctx (arg0) (.str "multiple") (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "Open" r = .ok g2 { r with rt := rt3 }) →
    (mkDict (rt3) = .ok mp4 rt5) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp4) : RM Unit) (rt5) = .ok () rt6) →
    (∀ ctx, om.dictMerge ctx (mp4) (arg0) (rt6) = .ok none rt7) →
    ((isExactTuple (k_2) : RM Bool) (rt7) = .ok true (rt7)) →
    ((isFunction (g2) : RM Bool) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.callDict ctx (g2) (k_2) (mp4) (rt7) = .ok callex8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex8) "show" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) []) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_filedialog_py_askopenfilenames_wp : w19q_Lib_tkinter_filedialog_py_askopenfilenames_spec := by
  unfold w19q_Lib_tkinter_filedialog_py_askopenfilenames_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_filedialog_py_askopenfile_code (k_1 : Val) : Code :=
{
  name := "askopenfile"
  qualname := "askopenfile"
  flags := 67108875
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Ask for a filename to open, and returned the opened file", k_1]
  names := #["Open", "show", "open"]
  localsplusnames := #["mode", "options", "filename"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_filedialog_py_askopenfile_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Open" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt13 rt15 rt17 rt19 : Rt) (k_1 g1 mp3 arg1 callex7 m10 self11 call12 g16 arg0 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Open" r = .ok g1 { r with rt := rt2 }) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.dictMerge ctx (mp3) (arg1) (rt5) = .ok none rt6) →
    ((isExactTuple (k_1) : RM Bool) (rt6) = .ok true (rt6)) →
    ((isFunction (g1) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.callDict ctx (g1) (k_1) (mp3) (rt6) = .ok callex7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex7) "show" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "open" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [call12, arg0]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt13 rt15 : Rt) (k_1 g1 mp3 arg1 callex7 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Open" r = .ok g1 { r with rt := rt2 }) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.dictMerge ctx (mp3) (arg1) (rt5) = .ok none rt6) →
    ((isExactTuple (k_1) : RM Bool) (rt6) = .ok true (rt6)) →
    ((isFunction (g1) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.callDict ctx (g1) (k_1) (mp3) (rt6) = .ok callex7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex7) "show" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_filedialog_py_askopenfile_wp : w19q_Lib_tkinter_filedialog_py_askopenfile_spec := by
  unfold w19q_Lib_tkinter_filedialog_py_askopenfile_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_filedialog_py_askopenfiles_code (k_1 : Val) : Code :=
{
  name := "askopenfiles"
  qualname := "askopenfiles"
  flags := 67108875
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Ask for multiple filenames and return the open file\nobjects\n\nreturns a list of open file objects or an empty list if\ncancel selected\n", k_1]
  names := #["askopenfilenames", "append", "open"]
  localsplusnames := #["mode", "options", "files", "ofiles", "filename"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_filedialog_py_askopenfiles_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfiles_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "askopenfilenames" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt10 : Rt) (k_1 g1 mp3 arg1 callex7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfiles_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "askopenfilenames" r = .ok g1 { r with rt := rt2 }) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.dictMerge ctx (mp3) (arg1) (rt5) = .ok none rt6) →
    ((isExactTuple (k_1) : RM Bool) (rt6) = .ok true (rt6)) →
    ((isFunction (g1) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.callDict ctx (g1) (k_1) (mp3) (rt6) = .ok callex7 rt8) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callex7) (rt8) = .ok false rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (callex7) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt10 rt13 rt14 : Rt) (k_1 g1 mp3 arg1 callex7 it11 idx12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_askopenfiles_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "askopenfilenames" r = .ok g1 { r with rt := rt2 }) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.dictMerge ctx (mp3) (arg1) (rt5) = .ok none rt6) →
    ((isExactTuple (k_1) : RM Bool) (rt6) = .ok true (rt6)) →
    ((isFunction (g1) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.callDict ctx (g1) (k_1) (mp3) (rt6) = .ok callex7 rt8) →
    (rt8.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (callex7) (rt8) = .ok true rt10) →
    (3 < f.fast.size) →
    (∀ e c, (getIterStack e c (callex7) : RM (List Val)) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok [it11, idx12] rt13) →
    (∀ e, (virtualNext e (it11) (idx12) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.ref (rt10).heap.size) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_filedialog_py_askopenfiles_wp : w19q_Lib_tkinter_filedialog_py_askopenfiles_spec := by
  unfold w19q_Lib_tkinter_filedialog_py_askopenfiles_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_filedialog_py_asksaveasfile_code (k_1 : Val) : Code :=
{
  name := "asksaveasfile"
  qualname := "asksaveasfile"
  flags := 67108875
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Ask for a filename to save as, and returned the opened file", k_1]
  names := #["SaveAs", "show", "open"]
  localsplusnames := #["mode", "options", "filename"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_filedialog_py_asksaveasfile_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_asksaveasfile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SaveAs" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt13 rt15 rt17 rt19 : Rt) (k_1 g1 mp3 arg1 callex7 m10 self11 call12 g16 arg0 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_asksaveasfile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SaveAs" r = .ok g1 { r with rt := rt2 }) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.dictMerge ctx (mp3) (arg1) (rt5) = .ok none rt6) →
    ((isExactTuple (k_1) : RM Bool) (rt6) = .ok true (rt6)) →
    ((isFunction (g1) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.callDict ctx (g1) (k_1) (mp3) (rt6) = .ok callex7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex7) "show" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "open" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [call12, arg0]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt13 rt15 : Rt) (k_1 g1 mp3 arg1 callex7 m10 self11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_filedialog_py_asksaveasfile_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "SaveAs" r = .ok g1 { r with rt := rt2 }) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.dictMerge ctx (mp3) (arg1) (rt5) = .ok none rt6) →
    ((isExactTuple (k_1) : RM Bool) (rt6) = .ok true (rt6)) →
    ((isFunction (g1) : RM Bool) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.callDict ctx (g1) (k_1) (mp3) (rt6) = .ok callex7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex7) "show" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_filedialog_py_asksaveasfile_wp : w19q_Lib_tkinter_filedialog_py_asksaveasfile_spec := by
  unfold w19q_Lib_tkinter_filedialog_py_asksaveasfile_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_font_py_Font_config_code : Code :=
{
  name := "config"
  qualname := "Font.config"
  flags := 201326603
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Modify font attributes", .str "font", .str "config"]
  names := #["_call", "name", "_set", "_mkdict", "_split"]
  localsplusnames := #["self", "options"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_font_py_Font_config_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_Font_config_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt11 rt12 rt14 rt16 : Rt) (arg1 arg0 a4 a6 m8 self9 call10 intr13 callex15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_Font_config_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "_call" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (arg0) "_set" ({ rt5 with heap := (rt5).heap.push (.list ([.str "font", .str "config", a6] : List Val).toArray) }) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.listExtend ctx (.ref (rt5).heap.size) (call10) (rt11) = .ok () rt12) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt5).heap.size) (rt12) = .ok intr13 rt14) →
    ((isExactTuple (intr13) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (a4) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (a4) (intr13) (.null) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt12 rt15 rt17 rt19 : Rt) (arg1 arg0 m4 self5 m7 self8 m10 self11 a13 call14 call16 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_Font_config_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_mkdict" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "_split" (rt3) = .ok (m7, self8) rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "_call" (rt6) = .ok (m10, self11) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt9) = .ok a13 rt12) →
    (methodParts (m10) (rt12) = .ok none (rt12)) →
    (isFunction (m10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "font", .str "config", a13]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (m7) (rt15) = .ok none (rt15)) →
    (isFunction (m7) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (m4) (rt17) = .ok none (rt17)) →
    (isFunction (m4) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_font_py_Font_config_wp : w19q_Lib_tkinter_font_py_Font_config_spec := by
  unfold w19q_Lib_tkinter_font_py_Font_config_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_font_py_Font_measure_code : Code :=
{
  name := "measure"
  qualname := "Font.measure"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return text width", .str "-displayof", .str "font", .str "measure"]
  names := #["_tk", "getint", "_call", "name"]
  localsplusnames := #["self", "text", "displayof", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_font_py_Font_measure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_Font_measure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (arg1 arg2 arg0 a4 m6 self7 a9 a11 intr13 callex15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_Font_measure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) = .ok true rt2) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_tk" ({ rt2 with heap := (rt2).heap.push (.tuple ([.str "-displayof", arg2, arg1] : List Val).toArray) }) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "getint" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_call" (rt5) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt8) = .ok a11 rt10) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (.ref (rt2).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([.str "font", .str "measure", a11] : List Val).toArray) }) = .ok () rt12) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt12) = .ok intr13 rt14) →
    ((isExactTuple (intr13) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (a9) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (a9) (intr13) (.null) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m6) (rt16) = .ok none (rt16)) →
    (isFunction (m6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [callex15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (arg1 arg2 arg0 a4 m6 self7 a9 a11 intr13 callex15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_Font_measure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.tuple ([arg1] : List Val).toArray) }) = .ok false rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "_tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "getint" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_call" (rt5) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt8) = .ok a11 rt10) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([.str "font", .str "measure", a11] : List Val).toArray) }) = .ok () rt12) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt12) = .ok intr13 rt14) →
    ((isExactTuple (intr13) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (a9) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (a9) (intr13) (.null) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m6) (rt16) = .ok none (rt16)) →
    (isFunction (m6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [callex15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_font_py_Font_measure_wp : w19q_Lib_tkinter_font_py_Font_measure_spec := by
  unfold w19q_Lib_tkinter_font_py_Font_measure_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_font_py_families_code (k_5 : Val) : Code :=
{
  name := "families"
  qualname := "families"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get font families (as a tuple)", .str "use font.families()", .str "-displayof", .str "font", .str "families", k_5]
  names := #["tkinter", "_get_default_root", "tk", "splitlist", "call"]
  localsplusnames := #["root", "displayof", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_LIST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_font_py_families_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_families_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    ((arg0 : Val) = Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tkinter" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (k_5 arg0 arg1 a4 m6 self7 a9 a11 intr13 callex15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_families_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    ((arg0 : Val) ≠ Val.none) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "splitlist" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt5) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "call" (rt8) = .ok a11 rt10) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (k_5) ({ rt10 with heap := (rt10).heap.push (.list ([.str "font", .str "families"] : List Val).toArray) }) = .ok () rt12) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt12) = .ok intr13 rt14) →
    ((isExactTuple (intr13) : RM Bool) (rt14) = .ok true (rt14)) →
    ((isFunction (a11) : RM Bool) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.callDict ctx (a11) (intr13) (.null) (rt14) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m6) (rt16) = .ok none (rt16)) →
    (isFunction (m6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [callex15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_font_py_families_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    ((arg0 : Val) ≠ Val.none) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 31 } (ev1) (rt2)))

theorem w19q_Lib_tkinter_font_py_families_wp : w19q_Lib_tkinter_font_py_families_spec := by
  unfold w19q_Lib_tkinter_font_py_families_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19q_Lib_tkinter_messagebox_py__show_code (k_4 : Val) : Code :=
{
  name := "_show"
  qualname := "_show"
  flags := 11
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "icon", .str "type", .str "title", .str "message", k_4]
  names := #["Message", "show", "isinstance", "bool", "YES", "NO", "str"]
  localsplusnames := #["title", "message", "_icon", "_type", "options", "res"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .LOAD_CONST, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .LOAD_CONST, arg := 3 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19q_Lib_tkinter_messagebox_py__show_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_4 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_messagebox_py__show_code k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt10 rt12 rt14 rt15 rt16 rt18 rt19 rt23 rt25 rt27 rt29 rt31 rt33 rt35 : Rt) (k_4 arg2 arg3 arg0 arg4 arg1 g11 mp13 callex17 m20 self21 call22 g24 g26 call28 g34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19q_Lib_tkinter_messagebox_py__show_code k_4) →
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
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg3) (rt2) = .ok false rt4) →
    (∀ ctx, om.isTrue ctx (arg0) (rt4) = .ok true rt6) →
    (∀ ctx, om.setItem ctx (arg4) (.str "title") (arg0) (rt6) = .ok () rt7) →
    (∀ ctx, om.isTrue ctx (arg1) (rt7) = .ok true rt9) →
    (∀ ctx, om.setItem ctx (arg4) (.str "message") (arg1) (rt9) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "Message" r = .ok g11 { r with rt := rt12 }) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    (∀ ctx, om.dictMerge ctx (mp13) (arg4) (rt15) = .ok none rt16) →
    ((isExactTuple (k_4) : RM Bool) (rt16) = .ok true (rt16)) →
    ((isFunction (g11) : RM Bool) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.callDict ctx (g11) (k_4) (mp13) (rt16) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex17) "show" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "isinstance" r = .ok g24 { r with rt := rt25 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "bool" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g24) (rt27) = .ok none (rt27)) →
    (isFunction (g24) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [call22, g26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok true rt31) →
    (∀ ctx, om.isTrue ctx (call22) (rt31) = .ok false rt33) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "NO" r = .ok g34 { r with rt := rt35 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (g34) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 })

theorem w19q_Lib_tkinter_messagebox_py__show_wp : w19q_Lib_tkinter_messagebox_py__show_spec := by
  unfold w19q_Lib_tkinter_messagebox_py__show_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def entries : List Entry := [
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Misc-place-content"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Misc.place_content"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 2 paths, sha256=57f57b657040b08b)."
    source := "Lib/tkinter/__init__.py:Misc.place_content"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Misc_place_content_spec
    thm := some ``w19q_Lib_tkinter___init___py_Misc_place_content_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Misc-place-slaves"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Misc.place_slaves"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=ab09dcd5f27fe662)."
    source := "Lib/tkinter/__init__.py:Misc.place_slaves"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Misc_place_slaves_spec
    thm := some ``w19q_Lib_tkinter___init___py_Misc_place_slaves_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Misc-grid-slaves"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Misc.grid_slaves"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 3 paths, sha256=f44157626c6feae9)."
    source := "Lib/tkinter/__init__.py:Misc.grid_slaves"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Misc_grid_slaves_spec
    thm := some ``w19q_Lib_tkinter___init___py_Misc_grid_slaves_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-XView-xview"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["XView.xview"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=18b115ed435b2a89)."
    source := "Lib/tkinter/__init__.py:XView.xview"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_XView_xview_spec
    thm := some ``w19q_Lib_tkinter___init___py_XView_xview_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-YView-yview"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["YView.yview"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=18b115ed435b2a89)."
    source := "Lib/tkinter/__init__.py:YView.yview"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_YView_yview_spec
    thm := some ``w19q_Lib_tkinter___init___py_YView_yview_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Wm-wm-iconphoto"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Wm.wm_iconphoto"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 3 paths, sha256=7a5e394abd92d7c3)."
    source := "Lib/tkinter/__init__.py:Wm.wm_iconphoto"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_spec
    thm := some ``w19q_Lib_tkinter___init___py_Wm_wm_iconphoto_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Canvas-coords"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.coords"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=5fcfbac154212c49)."
    source := "Lib/tkinter/__init__.py:Canvas.coords"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Canvas_coords_spec
    thm := some ``w19q_Lib_tkinter___init___py_Canvas_coords_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Text-edit"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.edit"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a181d702d52310e0)."
    source := "Lib/tkinter/__init__.py:Text.edit"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Text_edit_spec
    thm := some ``w19q_Lib_tkinter___init___py_Text_edit_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Text-image-create"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.image_create"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=bcf05dca70f6b0f7)."
    source := "Lib/tkinter/__init__.py:Text.image_create"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Text_image_create_spec
    thm := some ``w19q_Lib_tkinter___init___py_Text_image_create_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Text-peer-create"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.peer_create"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=a887db5794c367b0)."
    source := "Lib/tkinter/__init__.py:Text.peer_create"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Text_peer_create_spec
    thm := some ``w19q_Lib_tkinter___init___py_Text_peer_create_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-Text-replace"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.replace"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5ab7e954a64cb277)."
    source := "Lib/tkinter/__init__.py:Text.replace"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_Text_replace_spec
    thm := some ``w19q_Lib_tkinter___init___py_Text_replace_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py--setit---call--"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["_setit.__call__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=ee4a6b47d6e44e47)."
    source := "Lib/tkinter/__init__.py:_setit.__call__"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py__setit___call___spec
    thm := some ``w19q_Lib_tkinter___init___py__setit___call___wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-PhotoImage---init--"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["PhotoImage.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=15c778c579c28a5a)."
    source := "Lib/tkinter/__init__.py:PhotoImage.__init__"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_PhotoImage___init___spec
    thm := some ``w19q_Lib_tkinter___init___py_PhotoImage___init___wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-PhotoImage-copy-replace"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["PhotoImage.copy_replace"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 3 paths, sha256=a2147f85ee10df4a)."
    source := "Lib/tkinter/__init__.py:PhotoImage.copy_replace"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_spec
    thm := some ``w19q_Lib_tkinter___init___py_PhotoImage_copy_replace_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-PhotoImage-read"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["PhotoImage.read"]
    statement := "Certified bytecode WP with E37 blind external spec (13/13 non-trivial mutants killed, 3 paths, sha256=9d0e40a60fefea9b)."
    source := "Lib/tkinter/__init__.py:PhotoImage.read"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_PhotoImage_read_spec
    thm := some ``w19q_Lib_tkinter___init___py_PhotoImage_read_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-PhotoImage-write"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["PhotoImage.write"]
    statement := "Certified bytecode WP with E37 blind external spec (13/13 non-trivial mutants killed, 3 paths, sha256=5bd1fde195fe3f97)."
    source := "Lib/tkinter/__init__.py:PhotoImage.write"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_PhotoImage_write_spec
    thm := some ``w19q_Lib_tkinter___init___py_PhotoImage_write_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-PhotoImage-data"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["PhotoImage.data"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 3 paths, sha256=0a5674b285e8cf1c)."
    source := "Lib/tkinter/__init__.py:PhotoImage.data"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_PhotoImage_data_spec
    thm := some ``w19q_Lib_tkinter___init___py_PhotoImage_data_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter---init---py-BitmapImage---init--"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["BitmapImage.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=15c778c579c28a5a)."
    source := "Lib/tkinter/__init__.py:BitmapImage.__init__"
    status := .proven
    prop := ``w19q_Lib_tkinter___init___py_BitmapImage___init___spec
    thm := some ``w19q_Lib_tkinter___init___py_BitmapImage___init___wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-colorchooser-py-askcolor"
    pyFile := "Lib/tkinter/colorchooser.py"
    pyFns := ["askcolor"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=1d98d9c05da92634)."
    source := "Lib/tkinter/colorchooser.py:askcolor"
    status := .proven
    prop := ``w19q_Lib_tkinter_colorchooser_py_askcolor_spec
    thm := some ``w19q_Lib_tkinter_colorchooser_py_askcolor_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-dialog-py-Dialog---init--"
    pyFile := "Lib/tkinter/dialog.py"
    pyFns := ["Dialog.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 2 paths, sha256=fecae1f3cd283178)."
    source := "Lib/tkinter/dialog.py:Dialog.__init__"
    status := .proven
    prop := ``w19q_Lib_tkinter_dialog_py_Dialog___init___spec
    thm := some ``w19q_Lib_tkinter_dialog_py_Dialog___init___wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-dnd-py-DndHandler---del--"
    pyFile := "Lib/tkinter/dnd.py"
    pyFns := ["DndHandler.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=396780a0c5a7afa6)."
    source := "Lib/tkinter/dnd.py:DndHandler.__del__"
    status := .proven
    prop := ``w19q_Lib_tkinter_dnd_py_DndHandler___del___spec
    thm := some ``w19q_Lib_tkinter_dnd_py_DndHandler___del___wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-filedialog-py-Open--fixresult"
    pyFile := "Lib/tkinter/filedialog.py"
    pyFns := ["Open._fixresult"]
    statement := "Certified bytecode WP with E37 blind external spec (6/8 non-trivial mutants killed, 3 paths, sha256=c7ecd81ad02535a7)."
    source := "Lib/tkinter/filedialog.py:Open._fixresult"
    status := .proven
    prop := ``w19q_Lib_tkinter_filedialog_py_Open__fixresult_spec
    thm := some ``w19q_Lib_tkinter_filedialog_py_Open__fixresult_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-filedialog-py-askopenfilenames"
    pyFile := "Lib/tkinter/filedialog.py"
    pyFns := ["askopenfilenames"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=dfe26dbe523d7282)."
    source := "Lib/tkinter/filedialog.py:askopenfilenames"
    status := .proven
    prop := ``w19q_Lib_tkinter_filedialog_py_askopenfilenames_spec
    thm := some ``w19q_Lib_tkinter_filedialog_py_askopenfilenames_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-filedialog-py-askopenfile"
    pyFile := "Lib/tkinter/filedialog.py"
    pyFns := ["askopenfile"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=e59253006da4cd69)."
    source := "Lib/tkinter/filedialog.py:askopenfile"
    status := .proven
    prop := ``w19q_Lib_tkinter_filedialog_py_askopenfile_spec
    thm := some ``w19q_Lib_tkinter_filedialog_py_askopenfile_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-filedialog-py-askopenfiles"
    pyFile := "Lib/tkinter/filedialog.py"
    pyFns := ["askopenfiles"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=675d5397e7e33746)."
    source := "Lib/tkinter/filedialog.py:askopenfiles"
    status := .proven
    prop := ``w19q_Lib_tkinter_filedialog_py_askopenfiles_spec
    thm := some ``w19q_Lib_tkinter_filedialog_py_askopenfiles_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-filedialog-py-asksaveasfile"
    pyFile := "Lib/tkinter/filedialog.py"
    pyFns := ["asksaveasfile"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 3 paths, sha256=e59253006da4cd69)."
    source := "Lib/tkinter/filedialog.py:asksaveasfile"
    status := .proven
    prop := ``w19q_Lib_tkinter_filedialog_py_asksaveasfile_spec
    thm := some ``w19q_Lib_tkinter_filedialog_py_asksaveasfile_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-font-py-Font-config"
    pyFile := "Lib/tkinter/font.py"
    pyFns := ["Font.config"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=4f96a979b0b9869c)."
    source := "Lib/tkinter/font.py:Font.config"
    status := .proven
    prop := ``w19q_Lib_tkinter_font_py_Font_config_spec
    thm := some ``w19q_Lib_tkinter_font_py_Font_config_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-font-py-Font-measure"
    pyFile := "Lib/tkinter/font.py"
    pyFns := ["Font.measure"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=0f93209b1defc194)."
    source := "Lib/tkinter/font.py:Font.measure"
    status := .proven
    prop := ``w19q_Lib_tkinter_font_py_Font_measure_spec
    thm := some ``w19q_Lib_tkinter_font_py_Font_measure_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-font-py-families"
    pyFile := "Lib/tkinter/font.py"
    pyFns := ["families"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 3 paths, sha256=c1514dc9ff490087)."
    source := "Lib/tkinter/font.py:families"
    status := .proven
    prop := ``w19q_Lib_tkinter_font_py_families_spec
    thm := some ``w19q_Lib_tkinter_font_py_families_wp },
  { id := "bytecode-wp-w19q-Lib-tkinter-messagebox-py--show"
    pyFile := "Lib/tkinter/messagebox.py"
    pyFns := ["_show"]
    statement := "Certified bytecode WP with E37 blind external spec (11/14 non-trivial mutants killed, 2 paths, sha256=eb8819b1caf6f7e0)."
    source := "Lib/tkinter/messagebox.py:_show"
    status := .proven
    prop := ``w19q_Lib_tkinter_messagebox_py__show_spec
    thm := some ``w19q_Lib_tkinter_messagebox_py__show_wp }
]

end PyLean.Bytecode.Wave19q
