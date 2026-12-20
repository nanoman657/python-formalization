import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 16 (Wave16k): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave16k

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w16k_Lib_tkinter___init___py_Canvas_tag_bind_code : Code :=
{
  name := "tag_bind"
  qualname := "Canvas.tag_bind"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Bind to all items with TAGORID at event SEQUENCE a call to function FUNC.\n\nAn additional boolean parameter ADD specifies whether FUNC will be\ncalled additionally to the other bound function or whether it will\nreplace the previous function. See bind for the return value.", .str "bind"]
  names := #["_bind", "_w"]
  localsplusnames := #["self", "tagOrId", "sequence", "func", "add"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_tag_bind_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_tag_bind_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_bind" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 : Rt) (arg0 m2 self3 a5 arg1 arg2 arg3 arg4 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_tag_bind_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "_bind" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt1) = .ok a5 rt4) →
    (methodParts (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "bind", arg1].toArray) }) = .ok none ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "bind", arg1].toArray) })) →
    (isFunction (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "bind", arg1].toArray) }) = .ok false ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "bind", arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.ref (rt4).heap.size, arg2, arg3, arg4]) [] ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "bind", arg1].toArray) }) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_tag_bind_wp : w16k_Lib_tkinter___init___py_Canvas_tag_bind_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_tag_bind_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_canvasx_code : Code :=
{
  name := "canvasx"
  qualname := "Canvas.canvasx"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return the canvas x coordinate of pixel position SCREENX rounded\nto nearest multiple of GRIDSPACING units.", .str "canvasx"]
  names := #["tk", "getdouble", "call", "_w"]
  localsplusnames := #["self", "screenx", "gridspacing"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_canvasx_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_canvasx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 arg2 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_canvasx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getdouble" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "canvasx", arg1, arg2]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_canvasx_wp : w16k_Lib_tkinter___init___py_Canvas_canvasx_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_canvasx_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_canvasy_code : Code :=
{
  name := "canvasy"
  qualname := "Canvas.canvasy"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return the canvas y coordinate of pixel position SCREENY rounded\nto nearest multiple of GRIDSPACING units.", .str "canvasy"]
  names := #["tk", "getdouble", "call", "_w"]
  localsplusnames := #["self", "screeny", "gridspacing"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_canvasy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_canvasy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 arg2 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_canvasy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getdouble" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "canvasy", arg1, arg2]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_canvasy_wp : w16k_Lib_tkinter___init___py_Canvas_canvasy_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_canvasy_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_coords_code : Code :=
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
}

def w16k_Lib_tkinter___init___py_Canvas_coords_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_coords_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_flatten" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w16k_Lib_tkinter___init___py_Canvas_coords_wp : w16k_Lib_tkinter___init___py_Canvas_coords_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_coords_spec
  intros
  bytecode_wp


def w16k_Lib_tkinter___init___py_Canvas_create_arc_code : Code :=
{
  name := "create_arc"
  qualname := "Canvas.create_arc"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create arc shaped region with coordinates x1,y1,x2,y2.", .str "arc"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_arc_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_arc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_arc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "arc", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_arc_wp : w16k_Lib_tkinter___init___py_Canvas_create_arc_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_arc_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_bitmap_code : Code :=
{
  name := "create_bitmap"
  qualname := "Canvas.create_bitmap"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create bitmap with coordinates x1,y1.", .str "bitmap"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_bitmap_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_bitmap_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_bitmap_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "bitmap", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_bitmap_wp : w16k_Lib_tkinter___init___py_Canvas_create_bitmap_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_bitmap_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_image_code : Code :=
{
  name := "create_image"
  qualname := "Canvas.create_image"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create image item with coordinates x1,y1.", .str "image"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_image_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_image_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_image_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "image", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_image_wp : w16k_Lib_tkinter___init___py_Canvas_create_image_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_image_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_line_code : Code :=
{
  name := "create_line"
  qualname := "Canvas.create_line"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create line with coordinates x1,y1,...,xn,yn.", .str "line"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_line_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_line_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "line", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_line_wp : w16k_Lib_tkinter___init___py_Canvas_create_line_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_line_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_oval_code : Code :=
{
  name := "create_oval"
  qualname := "Canvas.create_oval"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create oval with coordinates x1,y1,x2,y2.", .str "oval"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_oval_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_oval_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_oval_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "oval", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_oval_wp : w16k_Lib_tkinter___init___py_Canvas_create_oval_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_oval_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_polygon_code : Code :=
{
  name := "create_polygon"
  qualname := "Canvas.create_polygon"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create polygon with coordinates x1,y1,...,xn,yn.", .str "polygon"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_polygon_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_polygon_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_polygon_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "polygon", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_polygon_wp : w16k_Lib_tkinter___init___py_Canvas_create_polygon_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_polygon_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_rectangle_code : Code :=
{
  name := "create_rectangle"
  qualname := "Canvas.create_rectangle"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create rectangle with coordinates x1,y1,x2,y2.", .str "rectangle"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_rectangle_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_rectangle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_rectangle_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "rectangle", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_rectangle_wp : w16k_Lib_tkinter___init___py_Canvas_create_rectangle_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_rectangle_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_text_code : Code :=
{
  name := "create_text"
  qualname := "Canvas.create_text"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create text with coordinates x1,y1.", .str "text"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_text_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "text", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_text_wp : w16k_Lib_tkinter___init___py_Canvas_create_text_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_text_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_create_window_code : Code :=
{
  name := "create_window"
  qualname := "Canvas.create_window"
  flags := 201326607
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Create window with coordinates x1,y1,x2,y2.", .str "window"]
  names := #["_create"]
  localsplusnames := #["self", "args", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_create_window_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_window_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_create_window_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg0) "_create" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "window", arg1, arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_create_window_wp : w16k_Lib_tkinter___init___py_Canvas_create_window_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_create_window_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_dchars_code : Code :=
{
  name := "dchars"
  qualname := "Canvas.dchars"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Delete characters of text items identified by tag or id in ARGS (possibly\nseveral times) from FIRST to LAST character (including).", .str "dchars"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_dchars_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_dchars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 res8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_dchars_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "dchars"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_dchars_wp : w16k_Lib_tkinter___init___py_Canvas_dchars_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_dchars_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_delete_code : Code :=
{
  name := "delete"
  qualname := "Canvas.delete"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Delete items identified by all tag or ids contained in ARGS.", .str "delete"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_delete_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_delete_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 res8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_delete_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "delete"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_delete_wp : w16k_Lib_tkinter___init___py_Canvas_delete_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_delete_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_dtag_code : Code :=
{
  name := "dtag"
  qualname := "Canvas.dtag"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Delete tag or id given as last arguments in ARGS from items\nidentified by first argument in ARGS.", .str "dtag"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_dtag_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_dtag_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 res8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_dtag_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "dtag"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_dtag_wp : w16k_Lib_tkinter___init___py_Canvas_dtag_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_dtag_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_find_above_code : Code :=
{
  name := "find_above"
  qualname := "Canvas.find_above"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return items above TAGORID.", .str "above"]
  names := #["find"]
  localsplusnames := #["self", "tagOrId"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_find_above_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_above_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_above_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "above", arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_find_above_wp : w16k_Lib_tkinter___init___py_Canvas_find_above_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_find_above_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_find_all_code : Code :=
{
  name := "find_all"
  qualname := "Canvas.find_all"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return all items.", .str "all"]
  names := #["find"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_find_all_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_all_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_all_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "all"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_find_all_wp : w16k_Lib_tkinter___init___py_Canvas_find_all_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_find_all_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_find_below_code : Code :=
{
  name := "find_below"
  qualname := "Canvas.find_below"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return all items below TAGORID.", .str "below"]
  names := #["find"]
  localsplusnames := #["self", "tagOrId"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_find_below_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_below_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_below_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "below", arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_find_below_wp : w16k_Lib_tkinter___init___py_Canvas_find_below_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_find_below_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_find_closest_code : Code :=
{
  name := "find_closest"
  qualname := "Canvas.find_closest"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return item which is closest to pixel at X, Y.\nIf several match take the top-most.\nAll items closer than HALO are considered overlapping (all are\nclosest). If START is specified the next below this tag is taken.", .str "closest"]
  names := #["find"]
  localsplusnames := #["self", "x", "y", "halo", "start"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_find_closest_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_closest_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 arg3 arg4 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_closest_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "closest", arg1, arg2, arg3, arg4]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_find_closest_wp : w16k_Lib_tkinter___init___py_Canvas_find_closest_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_find_closest_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_find_enclosed_code : Code :=
{
  name := "find_enclosed"
  qualname := "Canvas.find_enclosed"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return all items in rectangle defined\nby X1,Y1,X2,Y2.", .str "enclosed"]
  names := #["find"]
  localsplusnames := #["self", "x1", "y1", "x2", "y2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_find_enclosed_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_enclosed_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 arg3 arg4 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_enclosed_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "enclosed", arg1, arg2, arg3, arg4]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_find_enclosed_wp : w16k_Lib_tkinter___init___py_Canvas_find_enclosed_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_find_enclosed_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_find_overlapping_code : Code :=
{
  name := "find_overlapping"
  qualname := "Canvas.find_overlapping"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return all items which overlap the rectangle\ndefined by X1,Y1,X2,Y2.", .str "overlapping"]
  names := #["find"]
  localsplusnames := #["self", "x1", "y1", "x2", "y2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_find_overlapping_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_overlapping_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 arg3 arg4 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_overlapping_code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "overlapping", arg1, arg2, arg3, arg4]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_find_overlapping_wp : w16k_Lib_tkinter___init___py_Canvas_find_overlapping_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_find_overlapping_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_find_withtag_code : Code :=
{
  name := "find_withtag"
  qualname := "Canvas.find_withtag"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return all items with TAGORID.", .str "withtag"]
  names := #["find"]
  localsplusnames := #["self", "tagOrId"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_find_withtag_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_withtag_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_find_withtag_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "find" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "withtag", arg1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_find_withtag_wp : w16k_Lib_tkinter___init___py_Canvas_find_withtag_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_find_withtag_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_focus_code : Code :=
{
  name := "focus"
  qualname := "Canvas.focus"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set focus to the first item specified in ARGS.", .str "focus"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_focus_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_focus_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 res8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_focus_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "focus"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_focus_wp : w16k_Lib_tkinter___init___py_Canvas_focus_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_focus_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_gettags_code : Code :=
{
  name := "gettags"
  qualname := "Canvas.gettags"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return tags associated with the first item specified in ARGS.", .str "gettags"]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_gettags_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_gettags_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 res13 call15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_gettags_code) →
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
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt11).heap.size) (arg1) ({ rt11 with heap := (rt11).heap.push (.tuple [a12, .str "gettags"].toArray) }) = .ok res13 rt14) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m4) (rt16) = .ok none (rt16)) →
    (isFunction (m4) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_gettags_wp : w16k_Lib_tkinter___init___py_Canvas_gettags_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_gettags_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_icursor_code : Code :=
{
  name := "icursor"
  qualname := "Canvas.icursor"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set cursor at position POS in the item identified by TAGORID.\nIn ARGS TAGORID must be first.", .str "icursor"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_icursor_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_icursor_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 res8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_icursor_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "icursor"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_icursor_wp : w16k_Lib_tkinter___init___py_Canvas_icursor_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_icursor_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_index_code : Code :=
{
  name := "index"
  qualname := "Canvas.index"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return position of cursor as integer in item specified in ARGS.", .str "index"]
  names := #["tk", "getint", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_index_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_index_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 res13 call15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_index_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getint" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt11).heap.size) (arg1) ({ rt11 with heap := (rt11).heap.push (.tuple [a12, .str "index"].toArray) }) = .ok res13 rt14) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (m4) (rt16) = .ok none (rt16)) →
    (isFunction (m4) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_index_wp : w16k_Lib_tkinter___init___py_Canvas_index_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_index_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_insert_code : Code :=
{
  name := "insert"
  qualname := "Canvas.insert"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Insert TEXT in item TAGORID at position POS. ARGS must\nbe TAGORID POS TEXT.", .str "insert"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_insert_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_insert_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 res8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_insert_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "insert"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_insert_wp : w16k_Lib_tkinter___init___py_Canvas_insert_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_insert_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_itemcget_code : Code :=
{
  name := "itemcget"
  qualname := "Canvas.itemcget"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return the value of OPTION for item TAGORID.", .str "itemcget", .str "-"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "tagOrId", "option"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_itemcget_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_itemcget_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 rt13 : Rt) (arg0 a2 m4 self5 a7 arg1 arg2 res8 res10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_itemcget_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.str "-") (arg2) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "itemcget"].toArray) }) = .ok res8 rt9) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (.ref (rt9).heap.size) ({ rt9 with heap := (rt9).heap.push (.tuple [arg1, res8].toArray) }) = .ok res10 rt11) →
    (methodParts (m4) (rt11) = .ok none (rt11)) →
    (isFunction (m4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_itemcget_wp : w16k_Lib_tkinter___init___py_Canvas_itemcget_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_itemcget_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w16k_Lib_tkinter___init___py_Canvas_itemconfigure_code : Code :=
{
  name := "itemconfigure"
  qualname := "Canvas.itemconfigure"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Query or modify the configuration options of an item TAGORID.\n\nSimilar to configure() except that it applies to the specified item.\n", .str "itemconfigure"]
  names := #["_configure"]
  localsplusnames := #["self", "tagOrId", "cnf", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16k_Lib_tkinter___init___py_Canvas_itemconfigure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_itemconfigure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_configure" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 arg1 arg2 arg3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16k_Lib_tkinter___init___py_Canvas_itemconfigure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "_configure" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [.str "itemconfigure", arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [.str "itemconfigure", arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [.str "itemconfigure", arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [.str "itemconfigure", arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.ref (rt1).heap.size, arg2, arg3]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [.str "itemconfigure", arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16k_Lib_tkinter___init___py_Canvas_itemconfigure_wp : w16k_Lib_tkinter___init___py_Canvas_itemconfigure_spec := by
  unfold w16k_Lib_tkinter___init___py_Canvas_itemconfigure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-tag-bind"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.tag_bind"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=618f3f5f086fa1e2)."
    source := "Lib/tkinter/__init__.py:Canvas.tag_bind"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_tag_bind_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_tag_bind_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-canvasx"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.canvasx"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5380ea85ec61ce92)."
    source := "Lib/tkinter/__init__.py:Canvas.canvasx"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_canvasx_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_canvasx_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-canvasy"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.canvasy"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5380ea85ec61ce92)."
    source := "Lib/tkinter/__init__.py:Canvas.canvasy"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_canvasy_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_canvasy_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-coords"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.coords"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 1 paths, sha256=5fcfbac154212c49)."
    source := "Lib/tkinter/__init__.py:Canvas.coords"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_coords_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_coords_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-arc"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_arc"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_arc"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_arc_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_arc_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-bitmap"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_bitmap"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_bitmap"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_bitmap_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_bitmap_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-image"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_image"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_image"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_image_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_image_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-line"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_line"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_line"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_line_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_line_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-oval"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_oval"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_oval"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_oval_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_oval_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-polygon"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_polygon"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_polygon"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_polygon_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_polygon_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-rectangle"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_rectangle"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_rectangle"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_rectangle_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_rectangle_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-text"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_text"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_text"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_text_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_text_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-create-window"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.create_window"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=1cd8694e6450e077)."
    source := "Lib/tkinter/__init__.py:Canvas.create_window"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_create_window_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_create_window_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-dchars"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.dchars"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=cb334aed0b51d1fc)."
    source := "Lib/tkinter/__init__.py:Canvas.dchars"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_dchars_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_dchars_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-delete"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.delete"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=cb334aed0b51d1fc)."
    source := "Lib/tkinter/__init__.py:Canvas.delete"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_delete_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_delete_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-dtag"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.dtag"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=cb334aed0b51d1fc)."
    source := "Lib/tkinter/__init__.py:Canvas.dtag"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_dtag_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_dtag_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-find-above"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.find_above"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8f6c76c38b31030a)."
    source := "Lib/tkinter/__init__.py:Canvas.find_above"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_find_above_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_find_above_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-find-all"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.find_all"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=30ddc74435d73491)."
    source := "Lib/tkinter/__init__.py:Canvas.find_all"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_find_all_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_find_all_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-find-below"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.find_below"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8f6c76c38b31030a)."
    source := "Lib/tkinter/__init__.py:Canvas.find_below"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_find_below_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_find_below_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-find-closest"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.find_closest"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=908a27d880ab181b)."
    source := "Lib/tkinter/__init__.py:Canvas.find_closest"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_find_closest_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_find_closest_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-find-enclosed"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.find_enclosed"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=908a27d880ab181b)."
    source := "Lib/tkinter/__init__.py:Canvas.find_enclosed"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_find_enclosed_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_find_enclosed_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-find-overlapping"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.find_overlapping"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=908a27d880ab181b)."
    source := "Lib/tkinter/__init__.py:Canvas.find_overlapping"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_find_overlapping_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_find_overlapping_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-find-withtag"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.find_withtag"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8f6c76c38b31030a)."
    source := "Lib/tkinter/__init__.py:Canvas.find_withtag"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_find_withtag_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_find_withtag_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-focus"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.focus"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=72f94301ab5bfc7d)."
    source := "Lib/tkinter/__init__.py:Canvas.focus"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_focus_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_focus_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-gettags"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.gettags"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=2dc840f5523e3d1c)."
    source := "Lib/tkinter/__init__.py:Canvas.gettags"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_gettags_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_gettags_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-icursor"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.icursor"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=cb334aed0b51d1fc)."
    source := "Lib/tkinter/__init__.py:Canvas.icursor"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_icursor_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_icursor_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-index"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.index"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=2dc840f5523e3d1c)."
    source := "Lib/tkinter/__init__.py:Canvas.index"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_index_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_index_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-insert"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.insert"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=cb334aed0b51d1fc)."
    source := "Lib/tkinter/__init__.py:Canvas.insert"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_insert_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_insert_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-itemcget"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.itemcget"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=f424c356b5d5614c)."
    source := "Lib/tkinter/__init__.py:Canvas.itemcget"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_itemcget_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_itemcget_wp },
  { id := "bytecode-wp-w16k-Lib-tkinter---init---py-Canvas-itemconfigure"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Canvas.itemconfigure"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=612b081119a03f7b)."
    source := "Lib/tkinter/__init__.py:Canvas.itemconfigure"
    status := .proven
    prop := ``w16k_Lib_tkinter___init___py_Canvas_itemconfigure_spec
    thm := some ``w16k_Lib_tkinter___init___py_Canvas_itemconfigure_wp }
]

end PyLean.Bytecode.Wave16k
