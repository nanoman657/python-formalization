import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 16 (Wave16p): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave16p

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w16p_Lib_tkinter___init___py_Text_scan_dragto_code : Code :=
{
  name := "scan_dragto"
  qualname := "Text.scan_dragto"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Adjust the view of the text to 10 times the\ndifference between X and Y and the coordinates given in\nscan_mark.", .str "scan", .str "dragto"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "x", "y"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_scan_dragto_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_scan_dragto_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (arg0 a2 m4 self5 a7 arg1 arg2 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_scan_dragto_code) →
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
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "scan", .str "dragto", arg1, arg2]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_scan_dragto_wp : w16p_Lib_tkinter___init___py_Text_scan_dragto_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_scan_dragto_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_see_code : Code :=
{
  name := "see"
  qualname := "Text.see"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Scroll such that the character at INDEX is visible.", .str "see"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "index"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_see_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_see_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (arg0 a2 m4 self5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_see_code) →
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
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "see", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_see_wp : w16p_Lib_tkinter___init___py_Text_see_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_see_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_add_code : Code :=
{
  name := "tag_add"
  qualname := "Text.tag_add"
  flags := 201326599
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Add tag TAGNAME to all characters between INDEX1 and index2 in ARGS.\nAdditional pairs of indices may follow in ARGS.", .str "tag", .str "add"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "tagName", "index1", "args"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_add_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_add_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 arg2 arg3 res8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_add_code) →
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
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg3) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "tag", .str "add", arg1, arg2].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_add_wp : w16p_Lib_tkinter___init___py_Text_tag_add_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_add_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_unbind_code : Code :=
{
  name := "tag_unbind"
  qualname := "Text.tag_unbind"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Unbind for all characters with TAGNAME for event SEQUENCE  the\nfunction identified with FUNCID.", .str "tag", .str "bind"]
  names := #["_unbind", "_w"]
  localsplusnames := #["self", "tagName", "sequence", "funcid"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_unbind_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_unbind_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_unbind" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 : Rt) (arg0 m2 self3 a5 arg1 arg2 arg3 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_unbind_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg0) "_unbind" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt1) = .ok a5 rt4) →
    (methodParts (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1, arg2].toArray) }) = .ok none ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1, arg2].toArray) })) →
    (isFunction (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1, arg2].toArray) }) = .ok false ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1, arg2].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.ref (rt4).heap.size, arg3]) [] ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1, arg2].toArray) }) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_unbind_wp : w16p_Lib_tkinter___init___py_Text_tag_unbind_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_unbind_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_bind_code : Code :=
{
  name := "tag_bind"
  qualname := "Text.tag_bind"
  flags := 201326595
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Bind to all characters with TAGNAME at event SEQUENCE a call to function FUNC.\n\nAn additional boolean parameter ADD specifies whether FUNC will be\ncalled additionally to the other bound function or whether it will\nreplace the previous function. See bind for the return value.", .str "tag", .str "bind"]
  names := #["_bind", "_w"]
  localsplusnames := #["self", "tagName", "sequence", "func", "add"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_bind_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_bind_code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_bind_code) →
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
    (methodParts (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) }) = .ok none ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) })) →
    (isFunction (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) }) = .ok false ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.ref (rt4).heap.size, arg2, arg3, arg4]) [] ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) }) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_bind_wp : w16p_Lib_tkinter___init___py_Text_tag_bind_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_bind_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text__tag_bind_code : Code :=
{
  name := "_tag_bind"
  qualname := "Text._tag_bind"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "tag", .str "bind"]
  names := #["_bind", "_w"]
  localsplusnames := #["self", "tagName", "sequence", "func", "add"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text__tag_bind_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text__tag_bind_code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text__tag_bind_code) →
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
    (methodParts (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) }) = .ok none ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) })) →
    (isFunction (m2) ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) }) = .ok false ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.ref (rt4).heap.size, arg2, arg3, arg4]) [] ({ rt4 with heap := (rt4).heap.push (.tuple [a5, .str "tag", .str "bind", arg1].toArray) }) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text__tag_bind_wp : w16p_Lib_tkinter___init___py_Text__tag_bind_spec := by
  unfold w16p_Lib_tkinter___init___py_Text__tag_bind_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_cget_code (k_1 : Val) : Code :=
{
  name := "tag_cget"
  qualname := "Text.tag_cget"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return the value of OPTION for tag TAGNAME.", k_1, .str "-", .str "_", .str "tag", .str "cget"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "tagName", "option"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_cget_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_cget_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w16p_Lib_tkinter___init___py_Text_tag_cget_wp : w16p_Lib_tkinter___init___py_Text_tag_cget_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_cget_spec
  intros
  bytecode_wp

def w16p_Lib_tkinter___init___py_Text_tag_configure_code : Code :=
{
  name := "tag_configure"
  qualname := "Text.tag_configure"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Query or modify the configuration options of a tag TAGNAME.\n\nSimilar to configure() except that it applies to the specified tag.\n", .str "tag", .str "configure"]
  names := #["_configure"]
  localsplusnames := #["self", "tagName", "cnf", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_configure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_configure_code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_configure_code) →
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
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [.str "tag", .str "configure", arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [.str "tag", .str "configure", arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [.str "tag", .str "configure", arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [.str "tag", .str "configure", arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.ref (rt1).heap.size, arg2, arg3]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [.str "tag", .str "configure", arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_configure_wp : w16p_Lib_tkinter___init___py_Text_tag_configure_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_configure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_delete_code : Code :=
{
  name := "tag_delete"
  qualname := "Text.tag_delete"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Delete all tags in TAGNAMES.", .str "tag", .str "delete"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "tagNames"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_delete_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_delete_code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_delete_code) →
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
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "tag", .str "delete"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_delete_wp : w16p_Lib_tkinter___init___py_Text_tag_delete_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_delete_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_lower_code : Code :=
{
  name := "tag_lower"
  qualname := "Text.tag_lower"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Change the priority of tag TAGNAME such that it is lower\nthan the priority of BELOWTHIS.", .str "tag", .str "lower"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "tagName", "belowThis"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_lower_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_lower_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (arg0 a2 m4 self5 a7 arg1 arg2 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_lower_code) →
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
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "tag", .str "lower", arg1, arg2]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_lower_wp : w16p_Lib_tkinter___init___py_Text_tag_lower_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_lower_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_names_code : Code :=
{
  name := "tag_names"
  qualname := "Text.tag_names"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return a list of all tag names.", .str "tag", .str "names"]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self", "index"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_names_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_names_code) →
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
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "tag", .str "names", arg1]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_names_wp : w16p_Lib_tkinter___init___py_Text_tag_names_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_names_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_nextrange_code : Code :=
{
  name := "tag_nextrange"
  qualname := "Text.tag_nextrange"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "Return a list of start and end index for the first sequence of\ncharacters between INDEX1 and INDEX2 which all have tag TAGNAME.\nThe text is searched forward from INDEX1.", .str "tag", .str "nextrange"]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self", "tagName", "index1", "index2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_nextrange_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_nextrange_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 arg2 arg3 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_nextrange_code) →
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
    (∀ ctx, om.getMethod ctx (a2) "splitlist" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "tag", .str "nextrange", arg1, arg2, arg3]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_nextrange_wp : w16p_Lib_tkinter___init___py_Text_tag_nextrange_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_nextrange_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_prevrange_code : Code :=
{
  name := "tag_prevrange"
  qualname := "Text.tag_prevrange"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "Return a list of start and end index for the first sequence of\ncharacters between INDEX1 and INDEX2 which all have tag TAGNAME.\nThe text is searched backwards from INDEX1.", .str "tag", .str "prevrange"]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self", "tagName", "index1", "index2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_prevrange_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_prevrange_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 arg2 arg3 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_prevrange_code) →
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
    (∀ ctx, om.getMethod ctx (a2) "splitlist" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "tag", .str "prevrange", arg1, arg2, arg3]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_prevrange_wp : w16p_Lib_tkinter___init___py_Text_tag_prevrange_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_prevrange_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_raise_code : Code :=
{
  name := "tag_raise"
  qualname := "Text.tag_raise"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Change the priority of tag TAGNAME such that it is higher\nthan the priority of ABOVETHIS.", .str "tag", .str "raise"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "tagName", "aboveThis"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_raise_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_raise_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (arg0 a2 m4 self5 a7 arg1 arg2 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_raise_code) →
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
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "tag", .str "raise", arg1, arg2]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_raise_wp : w16p_Lib_tkinter___init___py_Text_tag_raise_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_raise_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_ranges_code : Code :=
{
  name := "tag_ranges"
  qualname := "Text.tag_ranges"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return a list of ranges of text which have tag TAGNAME.", .str "tag", .str "ranges"]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self", "tagName"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_ranges_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_ranges_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 arg1 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_ranges_code) →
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
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "tag", .str "ranges", arg1]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_ranges_wp : w16p_Lib_tkinter___init___py_Text_tag_ranges_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_ranges_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_tag_remove_code : Code :=
{
  name := "tag_remove"
  qualname := "Text.tag_remove"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Remove tag TAGNAME from all characters between INDEX1 and INDEX2.", .str "tag", .str "remove"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "tagName", "index1", "index2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_tag_remove_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_remove_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (arg0 a2 m4 self5 a7 arg1 arg2 arg3 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_tag_remove_code) →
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
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "tag", .str "remove", arg1, arg2, arg3]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_tag_remove_wp : w16p_Lib_tkinter___init___py_Text_tag_remove_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_tag_remove_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_window_cget_code (k_1 : Val) : Code :=
{
  name := "window_cget"
  qualname := "Text.window_cget"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return the value of OPTION of an embedded window at INDEX.", k_1, .str "-", .str "_", .str "window", .str "cget"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "index", "option"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_window_cget_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_window_cget_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (k_1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w16p_Lib_tkinter___init___py_Text_window_cget_wp : w16p_Lib_tkinter___init___py_Text_window_cget_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_window_cget_spec
  intros
  bytecode_wp

def w16p_Lib_tkinter___init___py_Text_window_configure_code : Code :=
{
  name := "window_configure"
  qualname := "Text.window_configure"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Query or modify the configuration options of an embedded window at INDEX.\n\nSimilar to configure() except that it applies to the specified\nembedded window.\n", .str "window", .str "configure"]
  names := #["_configure"]
  localsplusnames := #["self", "index", "cnf", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_window_configure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_window_configure_code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_window_configure_code) →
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
    (methodParts (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [.str "window", .str "configure", arg1].toArray) }) = .ok none ({ rt1 with heap := (rt1).heap.push (.tuple [.str "window", .str "configure", arg1].toArray) })) →
    (isFunction (m2) ({ rt1 with heap := (rt1).heap.push (.tuple [.str "window", .str "configure", arg1].toArray) }) = .ok false ({ rt1 with heap := (rt1).heap.push (.tuple [.str "window", .str "configure", arg1].toArray) })) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.ref (rt1).heap.size, arg2, arg3]) [] ({ rt1 with heap := (rt1).heap.push (.tuple [.str "window", .str "configure", arg1].toArray) }) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call4) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_window_configure_wp : w16p_Lib_tkinter___init___py_Text_window_configure_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_window_configure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_window_create_code : Code :=
{
  name := "window_create"
  qualname := "Text.window_create"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Create a window at INDEX.", .str "window", .str "create"]
  names := #["tk", "call", "_w", "_options"]
  localsplusnames := #["self", "index", "cnf", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_window_create_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_window_create_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt12 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 arg1 m9 self10 arg2 arg3 call11 res13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_window_create_code) →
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
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (arg0) "_options" ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "window", .str "create", arg1].toArray) }) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg2, arg3]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (call11) (rt12) = .ok res13 rt14) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_window_create_wp : w16p_Lib_tkinter___init___py_Text_window_create_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_window_create_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_window_names_code : Code :=
{
  name := "window_names"
  qualname := "Text.window_names"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return all names of embedded windows in this widget.", .str "window", .str "names"]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_window_names_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_window_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_window_names_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "splitlist" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "window", .str "names"]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_window_names_wp : w16p_Lib_tkinter___init___py_Text_window_names_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_window_names_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Text_yview_pickplace_code : Code :=
{
  name := "yview_pickplace"
  qualname := "Text.yview_pickplace"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Obsolete function, use see.", .str "yview", .str "-pickplace"]
  names := #["tk", "call", "_w"]
  localsplusnames := #["self", "what"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Text_yview_pickplace_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_yview_pickplace_code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Text_yview_pickplace_code) →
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
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt6).heap.size) (arg1) ({ rt6 with heap := (rt6).heap.push (.tuple [a7, .str "yview", .str "-pickplace"].toArray) }) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Text_yview_pickplace_wp : w16p_Lib_tkinter___init___py_Text_yview_pickplace_spec := by
  unfold w16p_Lib_tkinter___init___py_Text_yview_pickplace_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_OptionMenu___getitem___code : Code :=
{
  name := "__getitem__"
  qualname := "OptionMenu.__getitem__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "menu"]
  names := #["_OptionMenu__menu", "Widget", "__getitem__"]
  localsplusnames := #["self", "name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_OptionMenu___getitem___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_OptionMenu___getitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, evalCompareOp om ctx 88 (arg1) (.str "menu") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w16p_Lib_tkinter___init___py_OptionMenu___getitem___wp : w16p_Lib_tkinter___init___py_OptionMenu___getitem___spec := by
  unfold w16p_Lib_tkinter___init___py_OptionMenu___getitem___spec
  intros
  bytecode_wp

def w16p_Lib_tkinter___init___py_Image___del___code : Code :=
{
  name := "__del__"
  qualname := "Image.__del__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "image", .str "delete"]
  names := #["name", "tk", "call", "TclError"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[149, 39, 65, 0, 0, 193, 0, 11, 65, 15, 3, 193, 14, 1, 65, 15, 3]
}

def w16p_Lib_tkinter___init___py_Image___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "name" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt10 rt13 : Rt) (arg0 a2 a6 m8 self9 a11 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "name" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "call" (rt5) = .ok (m8, self9) rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt7) = .ok a11 rt10) →
    (methodParts (m8) (rt10) = .ok none (rt10)) →
    (isFunction (m8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [.str "image", .str "delete", a11]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "name" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Image___del___wp : w16p_Lib_tkinter___init___py_Image___del___spec := by
  unfold w16p_Lib_tkinter___init___py_Image___del___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Image___setitem___code : Code :=
{
  name := "__setitem__"
  qualname := "Image.__setitem__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "configure", .str "-"]
  names := #["tk", "call", "name"]
  localsplusnames := #["self", "key", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Image___setitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image___setitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 : Rt) (arg0 a2 m4 self5 a7 arg1 res8 arg2 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image___setitem___code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.str "-") (arg1) (rt6) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "configure", res8, arg2]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Image___setitem___wp : w16p_Lib_tkinter___init___py_Image___setitem___spec := by
  unfold w16p_Lib_tkinter___init___py_Image___setitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Image___getitem___code : Code :=
{
  name := "__getitem__"
  qualname := "Image.__getitem__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "configure", .str "-"]
  names := #["tk", "call", "name"]
  localsplusnames := #["self", "key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Image___getitem___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image___getitem___code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image___getitem___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.str "-") (arg1) (rt6) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "configure", res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Image___getitem___wp : w16p_Lib_tkinter___init___py_Image___getitem___spec := by
  unfold w16p_Lib_tkinter___init___py_Image___getitem___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Image_height_code : Code :=
{
  name := "height"
  qualname := "Image.height"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return the height of the image.", .str "image", .str "height"]
  names := #["tk", "getint", "call", "name"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Image_height_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image_height_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image_height_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getint" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "image", .str "height", a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Image_height_wp : w16p_Lib_tkinter___init___py_Image_height_spec := by
  unfold w16p_Lib_tkinter___init___py_Image_height_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Image_type_code : Code :=
{
  name := "type"
  qualname := "Image.type"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Return the type of the image, e.g. \"photo\" or \"bitmap\".", .str "image", .str "type"]
  names := #["tk", "call", "name"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Image_type_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image_type_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (arg0 a2 m4 self5 a7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image_type_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "image", .str "type", a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Image_type_wp : w16p_Lib_tkinter___init___py_Image_type_spec := by
  unfold w16p_Lib_tkinter___init___py_Image_type_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_Image_width_code : Code :=
{
  name := "width"
  qualname := "Image.width"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return the width of the image.", .str "image", .str "width"]
  names := #["tk", "getint", "call", "name"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_Image_width_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image_width_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 : Rt) (arg0 a2 m4 self5 a7 m9 self10 a12 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_Image_width_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getint" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "call" (rt6) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt8) = .ok a12 rt11) →
    (methodParts (m9) (rt11) = .ok none (rt11)) →
    (isFunction (m9) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "image", .str "width", a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m4) (rt14) = .ok none (rt14)) →
    (isFunction (m4) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_Image_width_wp : w16p_Lib_tkinter___init___py_Image_width_spec := by
  unfold w16p_Lib_tkinter___init___py_Image_width_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_PhotoImage_blank_code : Code :=
{
  name := "blank"
  qualname := "PhotoImage.blank"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Display a transparent image.", .str "blank"]
  names := #["tk", "call", "name"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_PhotoImage_blank_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_PhotoImage_blank_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (arg0 a2 m4 self5 a7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_PhotoImage_blank_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "blank"]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_PhotoImage_blank_wp : w16p_Lib_tkinter___init___py_PhotoImage_blank_spec := by
  unfold w16p_Lib_tkinter___init___py_PhotoImage_blank_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w16p_Lib_tkinter___init___py_PhotoImage_cget_code : Code :=
{
  name := "cget"
  qualname := "PhotoImage.cget"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return the value of OPTION.", .str "cget", .str "-"]
  names := #["tk", "call", "name"]
  localsplusnames := #["self", "option"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w16p_Lib_tkinter___init___py_PhotoImage_cget_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w16p_Lib_tkinter___init___py_PhotoImage_cget_code) →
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
    P[f.code]? = some (w16p_Lib_tkinter___init___py_PhotoImage_cget_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "call" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.binaryOp ctx 0 (.str "-") (arg1) (rt6) = .ok res8 rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "cget", res8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w16p_Lib_tkinter___init___py_PhotoImage_cget_wp : w16p_Lib_tkinter___init___py_PhotoImage_cget_spec := by
  unfold w16p_Lib_tkinter___init___py_PhotoImage_cget_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def entries : List Entry := [
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-scan-dragto"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.scan_dragto"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=b98ff8098a6be959)."
    source := "Lib/tkinter/__init__.py:Text.scan_dragto"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_scan_dragto_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_scan_dragto_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-see"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.see"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5728387faefed5c5)."
    source := "Lib/tkinter/__init__.py:Text.see"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_see_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_see_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-add"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_add"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=d08c7168ce4c0e5c)."
    source := "Lib/tkinter/__init__.py:Text.tag_add"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_add_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_add_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-unbind"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_unbind"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=287a255c8bf9ad74)."
    source := "Lib/tkinter/__init__.py:Text.tag_unbind"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_unbind_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_unbind_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-bind"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_bind"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=e0741d82ba1cf2ba)."
    source := "Lib/tkinter/__init__.py:Text.tag_bind"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_bind_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_bind_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text--tag-bind"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text._tag_bind"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=54d790ac54ae8611)."
    source := "Lib/tkinter/__init__.py:Text._tag_bind"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text__tag_bind_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text__tag_bind_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-cget"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_cget"]
    statement := "Certified bytecode WP with E37 blind external spec (8/13 non-trivial mutants killed, 1 paths, sha256=90a202fdbf89f7d0)."
    source := "Lib/tkinter/__init__.py:Text.tag_cget"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_cget_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_cget_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-configure"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_configure"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=97d9cd9c8db83e0b)."
    source := "Lib/tkinter/__init__.py:Text.tag_configure"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_configure_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_configure_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-delete"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_delete"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=7d468b8f5660aab0)."
    source := "Lib/tkinter/__init__.py:Text.tag_delete"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_delete_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_delete_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-lower"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_lower"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=b98ff8098a6be959)."
    source := "Lib/tkinter/__init__.py:Text.tag_lower"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_lower_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_lower_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-names"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_names"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3165e4dc86d706d8)."
    source := "Lib/tkinter/__init__.py:Text.tag_names"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_names_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_names_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-nextrange"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_nextrange"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=9f32caec2e27c6f1)."
    source := "Lib/tkinter/__init__.py:Text.tag_nextrange"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_nextrange_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_nextrange_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-prevrange"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_prevrange"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=9f32caec2e27c6f1)."
    source := "Lib/tkinter/__init__.py:Text.tag_prevrange"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_prevrange_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_prevrange_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-raise"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_raise"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=b98ff8098a6be959)."
    source := "Lib/tkinter/__init__.py:Text.tag_raise"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_raise_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_raise_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-ranges"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_ranges"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3165e4dc86d706d8)."
    source := "Lib/tkinter/__init__.py:Text.tag_ranges"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_ranges_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_ranges_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-tag-remove"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.tag_remove"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=d23ab02a33d787e3)."
    source := "Lib/tkinter/__init__.py:Text.tag_remove"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_tag_remove_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_tag_remove_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-window-cget"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.window_cget"]
    statement := "Certified bytecode WP with E37 blind external spec (8/13 non-trivial mutants killed, 1 paths, sha256=90a202fdbf89f7d0)."
    source := "Lib/tkinter/__init__.py:Text.window_cget"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_window_cget_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_window_cget_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-window-configure"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.window_configure"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=97d9cd9c8db83e0b)."
    source := "Lib/tkinter/__init__.py:Text.window_configure"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_window_configure_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_window_configure_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-window-create"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.window_create"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=a33ce1396fd942c7)."
    source := "Lib/tkinter/__init__.py:Text.window_create"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_window_create_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_window_create_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-window-names"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.window_names"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=825adf406b4034b4)."
    source := "Lib/tkinter/__init__.py:Text.window_names"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_window_names_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_window_names_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Text-yview-pickplace"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Text.yview_pickplace"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=7d468b8f5660aab0)."
    source := "Lib/tkinter/__init__.py:Text.yview_pickplace"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Text_yview_pickplace_spec
    thm := some ``w16p_Lib_tkinter___init___py_Text_yview_pickplace_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-OptionMenu---getitem--"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["OptionMenu.__getitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 1 paths, sha256=1939567b20384f5b)."
    source := "Lib/tkinter/__init__.py:OptionMenu.__getitem__"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_OptionMenu___getitem___spec
    thm := some ``w16p_Lib_tkinter___init___py_OptionMenu___getitem___wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Image---del--"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Image.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=9c6ca8e298fd97bf)."
    source := "Lib/tkinter/__init__.py:Image.__del__"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Image___del___spec
    thm := some ``w16p_Lib_tkinter___init___py_Image___del___wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Image---setitem--"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Image.__setitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=4c1e7ec2d56210b3)."
    source := "Lib/tkinter/__init__.py:Image.__setitem__"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Image___setitem___spec
    thm := some ``w16p_Lib_tkinter___init___py_Image___setitem___wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Image---getitem--"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Image.__getitem__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=d15cb8090e20b4ab)."
    source := "Lib/tkinter/__init__.py:Image.__getitem__"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Image___getitem___spec
    thm := some ``w16p_Lib_tkinter___init___py_Image___getitem___wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Image-height"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Image.height"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=bebc75ec1bafbfd4)."
    source := "Lib/tkinter/__init__.py:Image.height"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Image_height_spec
    thm := some ``w16p_Lib_tkinter___init___py_Image_height_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Image-type"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Image.type"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=fa693f3f0ae30a89)."
    source := "Lib/tkinter/__init__.py:Image.type"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Image_type_spec
    thm := some ``w16p_Lib_tkinter___init___py_Image_type_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-Image-width"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["Image.width"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=bebc75ec1bafbfd4)."
    source := "Lib/tkinter/__init__.py:Image.width"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_Image_width_spec
    thm := some ``w16p_Lib_tkinter___init___py_Image_width_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-PhotoImage-blank"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["PhotoImage.blank"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=401187cabae7cc40)."
    source := "Lib/tkinter/__init__.py:PhotoImage.blank"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_PhotoImage_blank_spec
    thm := some ``w16p_Lib_tkinter___init___py_PhotoImage_blank_wp },
  { id := "bytecode-wp-w16p-Lib-tkinter---init---py-PhotoImage-cget"
    pyFile := "Lib/tkinter/__init__.py"
    pyFns := ["PhotoImage.cget"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=e4f6b8098655ed24)."
    source := "Lib/tkinter/__init__.py:PhotoImage.cget"
    status := .proven
    prop := ``w16p_Lib_tkinter___init___py_PhotoImage_cget_spec
    thm := some ``w16p_Lib_tkinter___init___py_PhotoImage_cget_wp }
]

end PyLean.Bytecode.Wave16p
