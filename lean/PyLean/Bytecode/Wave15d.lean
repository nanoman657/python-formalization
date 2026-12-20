import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 15 (Wave15d): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave15d

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_code : Code :=
{
  name := "get_endidx"
  qualname := "_ReadlineWrapper.get_endidx"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (1)]
  names := #["_get_idxs"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_get_idxs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (arg0 m2 self3 call4 res6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_get_idxs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (call4) (Val.int 1) (rt5) = .ok res6 rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (res6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_wp : w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_spec := by
  unfold w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_render_py__style_escape_code : Code :=
{
  name := "_style_escape"
  qualname := "_style_escape"
  flags := 16777219
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["sgr", "tag", "_theme_style", "THEME"]
  localsplusnames := #["style"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_render_py__style_escape_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py__style_escape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "sgr" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 : Rt) (arg0 a2 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py__style_escape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "sgr" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "sgr" (rt4) = .ok a6 rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (a6) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 : Rt) (arg0 a2 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py__style_escape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "sgr" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "tag" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.str "") { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt12 rt13 rt16 : Rt) (arg0 a2 a6 g7 g9 call11 a14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py__style_escape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "sgr" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "tag" (rt4) = .ok a6 rt5) →
    (a6 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_theme_style" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "THEME" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) []) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "tag" (rt12) = .ok a14 rt13) →
    (methodParts (g7) (rt13) = .ok none (rt13)) →
    (isFunction (g7) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [call11, a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_render_py__style_escape_wp : w15d_Lib__pyrepl_render_py__style_escape_spec := by
  unfold w15d_Lib__pyrepl_render_py__style_escape_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___code : Code :=
{
  name := "__post_init__"
  qualname := "RenderedScreen.__post_init__"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "composed_lines"]
  names := #["object", "__setattr__", "_compose"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "object" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt10 rt12 : Rt) (g1 m4 self5 arg0 m7 self8 call9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "object" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__setattr__" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "_compose" (rt3) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (methodParts (m4) (rt10) = .ok none (rt10)) →
    (isFunction (m4) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, .str "composed_lines", call9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___wp : w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___spec := by
  unfold w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_code : Code :=
{
  name := "with_overlay"
  qualname := "RenderedScreen.with_overlay"
  flags := 150994947
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.none]
  names := #["type", "lines", "cursor", "overlays", "ScreenOverlay", "tuple"]
  localsplusnames := #["self", "y", "lines"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (g1 arg0 call3 a6 a8 a10 g11 arg1 g13 arg2 call15 call17 res19 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "lines" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "cursor" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "overlays" (rt7) = .ok a10 rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "ScreenOverlay" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "tuple" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg2]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g11) (rt16) = .ok none (rt16)) →
    (isFunction (g11) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1, call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (a10) (.ref (rt18).heap.size) ({ rt18 with heap := (rt18).heap.push (.tuple [call17].toArray) }) = .ok res19 rt20) →
    (methodParts (call3) (rt20) = .ok none (rt20)) →
    (isFunction (call3) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (call3) (withSelf (.null) [a6, a8, res19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_wp : w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_spec := by
  unfold w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_render_py_LineUpdate___post_init___code : Code :=
{
  name := "__post_init__"
  qualname := "LineUpdate.__post_init__"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "text"]
  names := #["object", "__setattr__", "render_cells", "cells"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_render_py_LineUpdate___post_init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py_LineUpdate___post_init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "object" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt13 : Rt) (g1 m4 self5 arg0 g6 a9 call10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py_LineUpdate___post_init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "object" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__setattr__" (rt2) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "render_cells" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cells" (rt7) = .ok a9 rt8) →
    (methodParts (g6) (rt8) = .ok none (rt8)) →
    (isFunction (g6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (m4) (rt11) = .ok none (rt11)) →
    (isFunction (m4) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, .str "text", call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_render_py_LineUpdate___post_init___wp : w15d_Lib__pyrepl_render_py_LineUpdate___post_init___spec := by
  unfold w15d_Lib__pyrepl_render_py_LineUpdate___post_init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_render_py_diff_render_lines_code (k_1 : Val) : Code :=
{
  name := "diff_render_lines"
  qualname := "diff_render_lines"
  flags := 16777219
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.none, k_1]
  names := #["min", "len", "cells", "controls", "width", "LineDiff"]
  localsplusnames := #["old", "new", "prefix", "start_x", "max_prefix", "old_suffix", "new_suffix", "old_cell", "new_cell"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 124 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 83 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 46 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_BACKWARD, arg := 129 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 82 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 122 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 98 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 116 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 120 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 20 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .JUMP_BACKWARD, arg := 127 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_BACKWARD, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .JUMP_BACKWARD, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 37 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 38 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_render_py_diff_render_lines_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_render_py_diff_render_lines_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, evalCompareOp om ctx 88 (arg0) (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w15d_Lib__pyrepl_render_py_diff_render_lines_wp : w15d_Lib__pyrepl_render_py_diff_render_lines_spec := by
  unfold w15d_Lib__pyrepl_render_py_diff_render_lines_spec
  intros
  bytecode_wp


def w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_code : Code :=
{
  name := "_strip_final_indent"
  qualname := "_strip_final_indent"
  flags := 16777219
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str " \t", .str "\n"]
  names := #["rstrip", "len"]
  localsplusnames := #["text", "short", "n"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "rstrip" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_wp : w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_spec := by
  unfold w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_spec
  intros
  bytecode_wp


def w15d_Lib__pyrepl_simple_interact_py__clear_screen_code : Code :=
{
  name := "_clear_screen"
  qualname := "_clear_screen"
  flags := 16777219
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "clear_screen"]
  names := #["_get_reader", "scheduled_commands", "append"]
  localsplusnames := #["reader"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_simple_interact_py__clear_screen_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_simple_interact_py__clear_screen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_get_reader" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 : Rt) (g1 call3 a6 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_simple_interact_py__clear_screen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_get_reader" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "scheduled_commands" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "append" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [.str "clear_screen"]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_simple_interact_py__clear_screen_wp : w15d_Lib__pyrepl_simple_interact_py__clear_screen_spec := by
  unfold w15d_Lib__pyrepl_simple_interact_py__clear_screen_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_simple_interact_py__more_lines_code (k_2 : Val) (k_4 : Val) : Code :=
{
  name := "_more_lines"
  qualname := "_more_lines"
  flags := 16777219
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 9
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "<stdin>", .str "single", k_2, .str "\n", k_4]
  names := #["_strip_final_indent", "compile", "Exception", "splitlines", "len", "startswith", "strip", "endswith"]
  localsplusnames := #["console", "unicodetext", "src", "code", "lines", "last_line", "was_indented", "not_empty", "incomplete"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IS_OP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 130 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST, arg := 5 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST, arg := 5 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .COMPARE_OP, arg := 103 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST, arg := 5 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST, arg := 6 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 7 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 8 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
}

def w15d_Lib__pyrepl_simple_interact_py__more_lines_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_simple_interact_py__more_lines_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_strip_final_indent" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 : Rt) (k_2 k_4 g1 arg1 call3 arg0 m6 self7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_simple_interact_py__more_lines_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_strip_final_indent" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "compile" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [call3, .str "<stdin>", .str "single"]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.bool (((if pyIs (rt9) (call8) (.none) then 1 else 0) ^^^ 0) != 0)) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_simple_interact_py__more_lines_wp : w15d_Lib__pyrepl_simple_interact_py__more_lines_spec := by
  unfold w15d_Lib__pyrepl_simple_interact_py__more_lines_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_code (k_5 : Val) : Code :=
{
  name := "_get_terminfo_dirs"
  qualname := "_get_terminfo_dirs"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Get list of directories to search for terminfo files.\n\nBased on ncurses behavior in:\n- ncurses/tinfo/db_iterator.c:_nc_next_db()\n- ncurses/tinfo/read_entry.c:_nc_read_entry()\n", .str "TERMINFO", .str ".terminfo", .str "TERMINFO_DIRS", .str ":", k_5]
  names := #["os", "environ", "get", "append", "Path", "home", "str", "RuntimeError", "split", "extend", "is_dir"]
  localsplusnames := #["dirs", "terminfo", "home", "terminfo_dirs", "d"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 4 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 49 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 185 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .RERAISE, arg := 0 }]
}

def w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_code k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list [].toArray) } → loadGlobal e "os" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_wp : w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_spec := by
  unfold w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_spec
  intros
  bytecode_wp


def w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_code : Code :=
{
  name := "_validate_terminal_name_or_raise"
  qualname := "_validate_terminal_name_or_raise"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "`terminal_name` must be a string", .str "`terminal_name` cannot be empty", .str "\x00", .str "NUL character found in `terminal_name`", .str "`terminal_name` cannot contain path separators"]
  names := #["isinstance", "str", "TypeError", "ValueError", "Path", "len", "parts"]
  localsplusnames := #["terminal_name", "t"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg0 g3 call5 g9 call11 ev13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_code) →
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
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str "`terminal_name` must be a string"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call11) (Val.null) (rt12) = .error (.exc ev13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev13)) (excFinalRt P { f with instrPtr := 34 } (ev13) (rt14))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 arg0 g3 call5 g11 call13 ev15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_code) →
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
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.isTrue ctx (arg0) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "ValueError" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [.str "`terminal_name` cannot be empty"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call13) (Val.null) (rt14) = .error (.exc ev15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .error (.exc (ev15)) (excFinalRt P { f with instrPtr := 53 } (ev15) (rt16))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg0 g3 call5 g13 call15 ev17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_code) →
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
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.isTrue ctx (arg0) (rt8) = .ok true rt10) →
    (∀ ctx, om.contains ctx (arg0) (.str "\x00") (rt10) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "ValueError" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str "NUL character found in `terminal_name`"]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call15) (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 71 } (ev17) (rt18)))

theorem w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_wp : w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_spec := by
  unfold w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_code : Code :=
{
  name := "_parse_terminfo_file"
  qualname := "TermInfo._parse_terminfo_file"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 20
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Parse a terminfo file.\n\nPopulate the _capabilities dict for easy retrieval\n\nBased on ncurses implementation in:\n- ncurses/tinfo/read_entry.c:_nc_read_termtype()\n- ncurses/tinfo/read_entry.c:_nc_read_file_entry()\n- ncurses/tinfo/lib_ti.c:tigetstr()\n", .str "TermInfo file for ", .str " too short", .str "<Hhhhhh", .str " uses unknown magic", .str "<h"]
  names := #["_read_terminfo_file", "len", "ValueError", "struct", "unpack", "MAGIC16", "MAGIC32", "iter_unpack", "zip", "_STRING_NAMES", "find", "_capabilities"]
  localsplusnames := #["self", "terminal_name", "data", "too_short", "offset", "magic", "name_size", "bool_count", "num_count", "str_count", "str_size", "number_size", "end_offset", "string_offset_data", "off", "string_offsets", "string_table", "capabilities", "cap", "end"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 12 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BINARY_SLICE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 86 }, { op := .STORE_FAST_STORE_FAST, arg := 120 }, { op := .STORE_FAST_STORE_FAST, arg := 154 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .STORE_FAST, arg := 11 }, { op := .JUMP_FORWARD, arg := 30 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 4 }, { op := .STORE_FAST, arg := 11 }, { op := .JUMP_FORWARD, arg := 16 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 70 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 71 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 72 }, { op := .LOAD_FAST_BORROW, arg := 11 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .LOAD_FAST_BORROW, arg := 12 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 13 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 13 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 14 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 238 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .STORE_FAST, arg := 15 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_FAST, arg := 12 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 74 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 74 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_SLICE, arg := 0 }, { op := .STORE_FAST, arg := 16 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 17 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 15 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 68 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 18 }, { op := .STORE_FAST, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 19 }, { op := .LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 60 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_FAST_BORROW, arg := 14 }, { op := .LOAD_FAST_BORROW, arg := 19 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 18 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 70 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 14 }, { op := .RERAISE, arg := 0 }]
}

def w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_read_terminfo_file" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_wp : w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_spec := by
  unfold w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_spec
  intros
  bytecode_wp


def w15d_Lib__pyrepl_terminfo_py_TermInfo_get_code : Code :=
{
  name := "get"
  qualname := "TermInfo.get"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Get terminal capability string by name.\n        ", .str "`cap` must be a string, not "]
  names := #["isinstance", "str", "TypeError", "type", "_capabilities", "get"]
  localsplusnames := #["self", "cap"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_terminfo_py_TermInfo_get_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py_TermInfo_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 : Rt) (g1 arg1 g3 call5 arg0 a10 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py_TermInfo_get_code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "_capabilities" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg1 g3 call5 g9 g11 call13 fmt15 call17 ev19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_terminfo_py_TermInfo_get_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "TypeError" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "type" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg1]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ sv, (call13) ≠ .str sv) →
    (∀ ctx, om.format ctx (call13) .null (rt14) = .ok fmt15 rt16) →
    (methodParts (g9) (rt16) = .ok none (rt16)) →
    (isFunction (g9) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str (String.join (([Val.str "`cap` must be a string, not ", fmt15] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call17) (Val.null) (rt18) = .error (.exc ev19) rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .error (.exc (ev19)) (excFinalRt P { f with instrPtr := 46 } (ev19) (rt20)))

theorem w15d_Lib__pyrepl_terminfo_py_TermInfo_get_wp : w15d_Lib__pyrepl_terminfo_py_TermInfo_get_spec := by
  unfold w15d_Lib__pyrepl_terminfo_py_TermInfo_get_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_trace_py_trace_text_code : Code :=
{
  name := "trace_text"
  qualname := "trace_text"
  flags := 16777219
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none, .str "..."]
  names := #["len", "repr"]
  localsplusnames := #["text", "limit"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_trace_py_trace_text_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_trace_py_trace_text_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w15d_Lib__pyrepl_trace_py_trace_text_wp : w15d_Lib__pyrepl_trace_py_trace_text_spec := by
  unfold w15d_Lib__pyrepl_trace_py_trace_text_spec
  intros
  bytecode_wp


def w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_code : Code :=
{
  name := "set_cursor_vis"
  qualname := "UnixConsole.set_cursor_vis"
  flags := 218103811
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "\nSet the visibility of the cursor.\n\nParameters:\n- visible (bool): Visibility flag.\n"]
  names := #["_UnixConsole__show_cursor", "_UnixConsole__hide_cursor"]
  localsplusnames := #["self", "visible"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (arg1 arg0 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_UnixConsole__show_cursor" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (arg1 arg0 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_UnixConsole__hide_cursor" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_wp : w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_spec := by
  unfold w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_code (k_2 : Val) : Code :=
{
  name := "clear"
  qualname := "UnixConsole.clear"
  flags := 218103811
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "\nClear the console screen.\n", .str "unix.clear", k_2]
  names := #["trace", "_UnixConsole__write_code", "_clear", "_UnixConsole__gone_tall", "_UnixConsole__move_tall", "_UnixConsole__move", "posxy", "sync_rendered_screen", "RenderedScreen", "empty"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trace" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt11 rt12 rt13 rt15 rt16 rt17 rt21 rt22 rt25 rt26 rt29 : Rt) (k_2 g1 call3 arg0 m6 self7 a9 call10 a14 m18 self19 g20 a23 call24 a27 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trace" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "unix.clear"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_UnixConsole__write_code" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "_clear" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_UnixConsole__gone_tall" (.bool true) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_UnixConsole__move_tall" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "_UnixConsole__move" (a14) (rt13) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "posxy" (k_2) (rt15) = .ok () rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "sync_rendered_screen" (rt16) = .ok (m18, self19) rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "RenderedScreen" r = .ok g20 { r with rt := rt21 }) →
    (∀ ctx, om.getAttr ctx (g20) "empty" (rt21) = .ok a23 rt22) →
    (methodParts (a23) (rt22) = .ok none (rt22)) →
    (isFunction (a23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (a23) (withSelf (.null) []) [] (rt22) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "posxy" (rt25) = .ok a27 rt26) →
    (methodParts (m18) (rt26) = .ok none (rt26)) →
    (isFunction (m18) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [call24, a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_wp : w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_spec := by
  unfold w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_utils_py_Span_from_re_code : Code :=
{
  name := "from_re"
  qualname := "Span.from_re"
  flags := 150994947
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["span"]
  localsplusnames := #["cls", "m", "group", "re_span"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_utils_py_Span_from_re_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_Span_from_re_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg1) "span" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 : Rt) (arg1 m2 self3 arg2 call4 arg0 res6 res8 res10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_Span_from_re_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getMethod ctx (arg1) "span" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg2]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 26 (call4) (Val.int 0) (rt5) = .ok res6 rt7) →
    (∀ ctx, om.binaryOp ctx 26 (call4) (Val.int 1) (rt7) = .ok res8 rt9) →
    (∀ ctx, om.binaryOp ctx 10 (res8) (Val.int 1) (rt9) = .ok res10 rt11) →
    (methodParts (arg0) (rt11) = .ok none (rt11)) →
    (isFunction (arg0) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [res6, res10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_utils_py_Span_from_re_wp : w15d_Lib__pyrepl_utils_py_Span_from_re_spec := by
  unfold w15d_Lib__pyrepl_utils_py_Span_from_re_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_utils_py__ascii_control_repr_code : Code :=
{
  name := "_ascii_control_repr"
  qualname := "_ascii_control_repr"
  flags := 16777219
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (32), .str "^", .str "^?"]
  names := #["ord", "chr"]
  localsplusnames := #["c", "code"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 32 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 64 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 127 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_utils_py__ascii_control_repr_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py__ascii_control_repr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "ord" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w15d_Lib__pyrepl_utils_py__ascii_control_repr_wp : w15d_Lib__pyrepl_utils_py__ascii_control_repr_spec := by
  unfold w15d_Lib__pyrepl_utils_py__ascii_control_repr_spec
  intros
  bytecode_wp


def w15d_Lib__pyrepl_utils_py_wlen_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "wlen"
  qualname := "wlen"
  flags := 16777219
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1), .str "\x1a", k_2, k_3]
  names := #["len", "str_width", "sum", "ANSI_ESCAPE_SEQUENCE", "findall", "count"]
  localsplusnames := #["s", "length", "sequence", "ctrl_z_cnt"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_utils_py_wlen_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_wlen_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "len" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w15d_Lib__pyrepl_utils_py_wlen_wp : w15d_Lib__pyrepl_utils_py_wlen_spec := by
  unfold w15d_Lib__pyrepl_utils_py_wlen_spec
  intros
  bytecode_wp


def w15d_Lib__pyrepl_utils_py_unbracket_code : Code :=
{
  name := "unbracket"
  qualname := "unbracket"
  flags := 83886083
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return `s` with \\001 and \\002 characters removed.\n\nIf `including_content` is True, content between \\001 and \\002 is also\nstripped.\n"]
  names := #["ZERO_WIDTH_BRACKET", "sub", "translate", "ZERO_WIDTH_TRANS"]
  localsplusnames := #["s", "including_content"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_utils_py_unbracket_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_unbracket_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 : Rt) (arg1 g3 m6 self7 arg0 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_unbracket_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "ZERO_WIDTH_BRACKET" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "sub" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.str "", arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 : Rt) (arg1 arg0 m4 self5 g6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_unbracket_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "translate" (rt2) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ZERO_WIDTH_TRANS" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (m4) (rt7) = .ok none (rt7)) →
    (isFunction (m4) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [g6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_utils_py_unbracket_wp : w15d_Lib__pyrepl_utils_py_unbracket_spec := by
  unfold w15d_Lib__pyrepl_utils_py_unbracket_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_code (k_0 : Val) : Code :=
{
  name := "from_tag"
  qualname := "StyleRef.from_tag"
  flags := 150994947
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[k_0]
  names := #[]
  localsplusnames := #["cls", "tag", "sgr"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 : Rt) (k_0 arg0 arg1 arg2 ev2 : Val) (kw1 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (methodParts (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok none ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (isFunction (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [arg1, arg2]) kw1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev2) rt3) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev2)) (excFinalRt P { f with instrPtr := 6 } (ev2) (rt3))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 : Rt) (k_0 arg0 arg1 arg2 callkw2 : Val) (kw1 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (kwNames (k_0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok kw1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (methodParts (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok none ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (isFunction (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (∀ ctx, om.call ctx (arg0) (withSelf (.null) [arg1, arg2]) kw1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok callkw2 rt3) →
    (rt3.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (callkw2) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_wp : w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_spec := by
  unfold w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_code : Code :=
{
  name := "is_plain"
  qualname := "StyleRef.is_plain"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["tag", "sgr"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IS_OP, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tag" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 : Val) (tb7 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tag" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (.bool (((if pyIs (rt1) (a2) (.none) then 1 else 0) ^^^ 0) != 0)) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "sgr" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok tb7 rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.bool (!(tb7))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tag" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (.bool (((if pyIs (rt1) (a2) (.none) then 1 else 0) ^^^ 0) != 0)) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.bool (((if pyIs (rt1) (a2) (.none) then 1 else 0) ^^^ 0) != 0)) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_wp : w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_spec := by
  unfold w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib_antigravity_py_geohash_code (k_1 : Val) (k_2 : Val) (k_3 : Val) (k_7 : Val) : Code :=
{
  name := "geohash"
  qualname := "geohash"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Compute geohash() using the Munroe algorithm.\n\n>>> geohash(37.421542, -122.085589, b'2005-05-26-10458.68')\n37.857713 -122.544543\n\n", k_1, k_2, k_3, .str "%f", .str "0.", .str "%d%s %d%s", k_7]
  names := #["hashlib", "md5", "hexdigest", "float", "fromhex", "print"]
  localsplusnames := #["latitude", "longitude", "datedow", "h", "x", "p", "q"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_AND_CLEAR, arg := 4 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 86 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 7 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 22 }, { op := .LOAD_CONST, arg := 7 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .RERAISE, arg := 0 }]
}

def w15d_Lib_antigravity_py_geohash_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 k_3 k_7 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_antigravity_py_geohash_code k_1 k_2 k_3 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hashlib" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w15d_Lib_antigravity_py_geohash_wp : w15d_Lib_antigravity_py_geohash_spec := by
  unfold w15d_Lib_antigravity_py_geohash_spec
  intros
  bytecode_wp


def w15d_Lib_curses_ascii_py__ctoi_code : Code :=
{
  name := "_ctoi"
  qualname := "_ctoi"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["isinstance", "str", "ord"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib_curses_ascii_py__ctoi_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py__ctoi_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 arg0 g3 call5 g9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py__ctoi_code) →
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
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "ord" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py__ctoi_code) →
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
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (arg0) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w15d_Lib_curses_ascii_py__ctoi_wp : w15d_Lib_curses_ascii_py__ctoi_spec := by
  unfold w15d_Lib_curses_ascii_py__ctoi_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib_curses_ascii_py_isascii_code : Code :=
{
  name := "isascii"
  qualname := "isascii"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0)]
  names := #["_ctoi"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 127 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib_curses_ascii_py_isascii_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isascii_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 call3 cmp5 cmp9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isascii_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 0) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok true rt8) →
    (∀ ctx, evalCompareOp om ctx 42 (call3) (Val.int 127) (rt8) = .ok cmp9 rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (cmp9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 call3 cmp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isascii_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 0) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (cmp5) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w15d_Lib_curses_ascii_py_isascii_wp : w15d_Lib_curses_ascii_py_isascii_spec := by
  unfold w15d_Lib_curses_ascii_py_isascii_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib_curses_ascii_py_isblank_code (k_1 : Val) : Code :=
{
  name := "isblank"
  qualname := "isblank"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.int (9), k_1]
  names := #["_ctoi"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib_curses_ascii_py_isblank_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isblank_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (k_1 g1 arg0 call3 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isblank_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.contains ctx (k_1) (call3) (rt4) = .ok in5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w15d_Lib_curses_ascii_py_isblank_wp : w15d_Lib_curses_ascii_py_isblank_spec := by
  unfold w15d_Lib_curses_ascii_py_isblank_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib_curses_ascii_py_iscntrl_code : Code :=
{
  name := "iscntrl"
  qualname := "iscntrl"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0)]
  names := #["_ctoi"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 31 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 127 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib_curses_ascii_py_iscntrl_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_iscntrl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 arg0 call3 cmp5 cmp9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_iscntrl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 0) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok true rt8) →
    (∀ ctx, evalCompareOp om ctx 42 (call3) (Val.int 31) (rt8) = .ok cmp9 rt10) →
    (∀ ctx, om.isTrue ctx (cmp9) (rt10) = .ok true rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (cmp9) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg0 call3 cmp5 cmp9 g13 call15 cmp17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_iscntrl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 0) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok true rt8) →
    (∀ ctx, evalCompareOp om ctx 42 (call3) (Val.int 31) (rt8) = .ok cmp9 rt10) →
    (∀ ctx, om.isTrue ctx (cmp9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_ctoi" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg0]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 72 (call15) (Val.int 127) (rt16) = .ok cmp17 rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (cmp17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 call3 cmp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_iscntrl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 0) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok false rt8) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt8) = .ok true rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (cmp5) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 arg0 call3 cmp5 g11 call13 cmp15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_iscntrl_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 0) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok false rt8) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_ctoi" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 72 (call13) (Val.int 127) (rt14) = .ok cmp15 rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (cmp15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w15d_Lib_curses_ascii_py_iscntrl_wp : w15d_Lib_curses_ascii_py_iscntrl_spec := by
  unfold w15d_Lib_curses_ascii_py_iscntrl_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib_curses_ascii_py_isdigit_code : Code :=
{
  name := "isdigit"
  qualname := "isdigit"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (48)]
  names := #["_ctoi"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 48 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 57 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib_curses_ascii_py_isdigit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isdigit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 call3 cmp5 cmp9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isdigit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 48) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok true rt8) →
    (∀ ctx, evalCompareOp om ctx 42 (call3) (Val.int 57) (rt8) = .ok cmp9 rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (cmp9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 call3 cmp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isdigit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 48) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (cmp5) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w15d_Lib_curses_ascii_py_isdigit_wp : w15d_Lib_curses_ascii_py_isdigit_spec := by
  unfold w15d_Lib_curses_ascii_py_isdigit_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib_curses_ascii_py_isgraph_code : Code :=
{
  name := "isgraph"
  qualname := "isgraph"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (33)]
  names := #["_ctoi"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 33 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 126 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib_curses_ascii_py_isgraph_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isgraph_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 call3 cmp5 cmp9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isgraph_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 33) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok true rt8) →
    (∀ ctx, evalCompareOp om ctx 42 (call3) (Val.int 126) (rt8) = .ok cmp9 rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (cmp9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 call3 cmp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_isgraph_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 33) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (cmp5) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w15d_Lib_curses_ascii_py_isgraph_wp : w15d_Lib_curses_ascii_py_isgraph_spec := by
  unfold w15d_Lib_curses_ascii_py_isgraph_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15d_Lib_curses_ascii_py_islower_code : Code :=
{
  name := "islower"
  qualname := "islower"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (97)]
  names := #["_ctoi"]
  localsplusnames := #["c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 97 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 122 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15d_Lib_curses_ascii_py_islower_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_islower_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg0 call3 cmp5 cmp9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_islower_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 97) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok true rt8) →
    (∀ ctx, evalCompareOp om ctx 42 (call3) (Val.int 122) (rt8) = .ok cmp9 rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (cmp9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 call3 cmp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15d_Lib_curses_ascii_py_islower_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_ctoi" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (Val.int 97) (call3) (rt4) = .ok cmp5 rt6) →
    (∀ ctx, om.isTrue ctx (cmp5) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (cmp5) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w15d_Lib_curses_ascii_py_islower_wp : w15d_Lib_curses_ascii_py_islower_spec := by
  unfold w15d_Lib_curses_ascii_py_islower_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w15d-Lib--pyrepl-readline-py--ReadlineWrapper-get-endidx"
    pyFile := "Lib/_pyrepl/readline.py"
    pyFns := ["_ReadlineWrapper.get_endidx"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=2cbea88a3caf7268)."
    source := "Lib/_pyrepl/readline.py:_ReadlineWrapper.get_endidx"
    status := .proven
    prop := ``w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_spec
    thm := some ``w15d_Lib__pyrepl_readline_py__ReadlineWrapper_get_endidx_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-render-py--style-escape"
    pyFile := "Lib/_pyrepl/render.py"
    pyFns := ["_style_escape"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=0c3050bc30cd5497)."
    source := "Lib/_pyrepl/render.py:_style_escape"
    status := .proven
    prop := ``w15d_Lib__pyrepl_render_py__style_escape_spec
    thm := some ``w15d_Lib__pyrepl_render_py__style_escape_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-render-py-RenderedScreen---post-init--"
    pyFile := "Lib/_pyrepl/render.py"
    pyFns := ["RenderedScreen.__post_init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=d6a9da5f5bd2afb2)."
    source := "Lib/_pyrepl/render.py:RenderedScreen.__post_init__"
    status := .proven
    prop := ``w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___spec
    thm := some ``w15d_Lib__pyrepl_render_py_RenderedScreen___post_init___wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-render-py-RenderedScreen-with-overlay"
    pyFile := "Lib/_pyrepl/render.py"
    pyFns := ["RenderedScreen.with_overlay"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=3c8de926c7dd9e13)."
    source := "Lib/_pyrepl/render.py:RenderedScreen.with_overlay"
    status := .proven
    prop := ``w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_spec
    thm := some ``w15d_Lib__pyrepl_render_py_RenderedScreen_with_overlay_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-render-py-LineUpdate---post-init--"
    pyFile := "Lib/_pyrepl/render.py"
    pyFns := ["LineUpdate.__post_init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=84fa1d7249d4c084)."
    source := "Lib/_pyrepl/render.py:LineUpdate.__post_init__"
    status := .proven
    prop := ``w15d_Lib__pyrepl_render_py_LineUpdate___post_init___spec
    thm := some ``w15d_Lib__pyrepl_render_py_LineUpdate___post_init___wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-render-py-diff-render-lines"
    pyFile := "Lib/_pyrepl/render.py"
    pyFns := ["diff_render_lines"]
    statement := "Certified bytecode WP with E37 blind external spec (15/16 non-trivial mutants killed, 1 paths, sha256=c3c23fa66fcd9efc)."
    source := "Lib/_pyrepl/render.py:diff_render_lines"
    status := .proven
    prop := ``w15d_Lib__pyrepl_render_py_diff_render_lines_spec
    thm := some ``w15d_Lib__pyrepl_render_py_diff_render_lines_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-simple-interact-py--strip-final-indent"
    pyFile := "Lib/_pyrepl/simple_interact.py"
    pyFns := ["_strip_final_indent"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 1 paths, sha256=a9fed8e80b148266)."
    source := "Lib/_pyrepl/simple_interact.py:_strip_final_indent"
    status := .proven
    prop := ``w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_spec
    thm := some ``w15d_Lib__pyrepl_simple_interact_py__strip_final_indent_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-simple-interact-py--clear-screen"
    pyFile := "Lib/_pyrepl/simple_interact.py"
    pyFns := ["_clear_screen"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=52d8a6f2f7a44c88)."
    source := "Lib/_pyrepl/simple_interact.py:_clear_screen"
    status := .proven
    prop := ``w15d_Lib__pyrepl_simple_interact_py__clear_screen_spec
    thm := some ``w15d_Lib__pyrepl_simple_interact_py__clear_screen_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-simple-interact-py--more-lines"
    pyFile := "Lib/_pyrepl/simple_interact.py"
    pyFns := ["_more_lines"]
    statement := "Certified bytecode WP with E37 blind external spec (10/14 non-trivial mutants killed, 2 paths, sha256=3c7b6e9833902d5f)."
    source := "Lib/_pyrepl/simple_interact.py:_more_lines"
    status := .proven
    prop := ``w15d_Lib__pyrepl_simple_interact_py__more_lines_spec
    thm := some ``w15d_Lib__pyrepl_simple_interact_py__more_lines_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-terminfo-py--get-terminfo-dirs"
    pyFile := "Lib/_pyrepl/terminfo.py"
    pyFns := ["_get_terminfo_dirs"]
    statement := "Certified bytecode WP with E37 blind external spec (9/16 non-trivial mutants killed, 1 paths, sha256=ebe5151ce2a91861)."
    source := "Lib/_pyrepl/terminfo.py:_get_terminfo_dirs"
    status := .proven
    prop := ``w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_spec
    thm := some ``w15d_Lib__pyrepl_terminfo_py__get_terminfo_dirs_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-terminfo-py--validate-terminal-name-or-raise"
    pyFile := "Lib/_pyrepl/terminfo.py"
    pyFns := ["_validate_terminal_name_or_raise"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 4 paths, sha256=a28e9bd0b1f4fc21)."
    source := "Lib/_pyrepl/terminfo.py:_validate_terminal_name_or_raise"
    status := .proven
    prop := ``w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_spec
    thm := some ``w15d_Lib__pyrepl_terminfo_py__validate_terminal_name_or_raise_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-terminfo-py-TermInfo--parse-terminfo-file"
    pyFile := "Lib/_pyrepl/terminfo.py"
    pyFns := ["TermInfo._parse_terminfo_file"]
    statement := "Certified bytecode WP with E37 blind external spec (14/16 non-trivial mutants killed, 1 paths, sha256=4336699bb0b56e3c)."
    source := "Lib/_pyrepl/terminfo.py:TermInfo._parse_terminfo_file"
    status := .proven
    prop := ``w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_spec
    thm := some ``w15d_Lib__pyrepl_terminfo_py_TermInfo__parse_terminfo_file_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-terminfo-py-TermInfo-get"
    pyFile := "Lib/_pyrepl/terminfo.py"
    pyFns := ["TermInfo.get"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 3 paths, sha256=0e86a75274ba32e9)."
    source := "Lib/_pyrepl/terminfo.py:TermInfo.get"
    status := .proven
    prop := ``w15d_Lib__pyrepl_terminfo_py_TermInfo_get_spec
    thm := some ``w15d_Lib__pyrepl_terminfo_py_TermInfo_get_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-trace-py-trace-text"
    pyFile := "Lib/_pyrepl/trace.py"
    pyFns := ["trace_text"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 1 paths, sha256=5e8d87d82a921994)."
    source := "Lib/_pyrepl/trace.py:trace_text"
    status := .proven
    prop := ``w15d_Lib__pyrepl_trace_py_trace_text_spec
    thm := some ``w15d_Lib__pyrepl_trace_py_trace_text_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-unix-console-py-UnixConsole-set-cursor-vis"
    pyFile := "Lib/_pyrepl/unix_console.py"
    pyFns := ["UnixConsole.set_cursor_vis"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=41e57df24051f69c)."
    source := "Lib/_pyrepl/unix_console.py:UnixConsole.set_cursor_vis"
    status := .proven
    prop := ``w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_spec
    thm := some ``w15d_Lib__pyrepl_unix_console_py_UnixConsole_set_cursor_vis_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-unix-console-py-UnixConsole-clear"
    pyFile := "Lib/_pyrepl/unix_console.py"
    pyFns := ["UnixConsole.clear"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=eae4206ecca47d23)."
    source := "Lib/_pyrepl/unix_console.py:UnixConsole.clear"
    status := .proven
    prop := ``w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_spec
    thm := some ``w15d_Lib__pyrepl_unix_console_py_UnixConsole_clear_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-utils-py-Span-from-re"
    pyFile := "Lib/_pyrepl/utils.py"
    pyFns := ["Span.from_re"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 2 paths, sha256=c05893d9da3c68d2)."
    source := "Lib/_pyrepl/utils.py:Span.from_re"
    status := .proven
    prop := ``w15d_Lib__pyrepl_utils_py_Span_from_re_spec
    thm := some ``w15d_Lib__pyrepl_utils_py_Span_from_re_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-utils-py--ascii-control-repr"
    pyFile := "Lib/_pyrepl/utils.py"
    pyFns := ["_ascii_control_repr"]
    statement := "Certified bytecode WP with E37 blind external spec (11/12 non-trivial mutants killed, 1 paths, sha256=b055482e6cc4a6d3)."
    source := "Lib/_pyrepl/utils.py:_ascii_control_repr"
    status := .proven
    prop := ``w15d_Lib__pyrepl_utils_py__ascii_control_repr_spec
    thm := some ``w15d_Lib__pyrepl_utils_py__ascii_control_repr_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-utils-py-wlen"
    pyFile := "Lib/_pyrepl/utils.py"
    pyFns := ["wlen"]
    statement := "Certified bytecode WP with E37 blind external spec (4/8 non-trivial mutants killed, 1 paths, sha256=474a78ab323b17c0)."
    source := "Lib/_pyrepl/utils.py:wlen"
    status := .proven
    prop := ``w15d_Lib__pyrepl_utils_py_wlen_spec
    thm := some ``w15d_Lib__pyrepl_utils_py_wlen_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-utils-py-unbracket"
    pyFile := "Lib/_pyrepl/utils.py"
    pyFns := ["unbracket"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=a170ce0321af7a1e)."
    source := "Lib/_pyrepl/utils.py:unbracket"
    status := .proven
    prop := ``w15d_Lib__pyrepl_utils_py_unbracket_spec
    thm := some ``w15d_Lib__pyrepl_utils_py_unbracket_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-utils-py-StyleRef-from-tag"
    pyFile := "Lib/_pyrepl/utils.py"
    pyFns := ["StyleRef.from_tag"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=225e086e8ce7c17a)."
    source := "Lib/_pyrepl/utils.py:StyleRef.from_tag"
    status := .proven
    prop := ``w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_spec
    thm := some ``w15d_Lib__pyrepl_utils_py_StyleRef_from_tag_wp },
  { id := "bytecode-wp-w15d-Lib--pyrepl-utils-py-StyleRef-is-plain"
    pyFile := "Lib/_pyrepl/utils.py"
    pyFns := ["StyleRef.is_plain"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=82aa3ab2189e2bf1)."
    source := "Lib/_pyrepl/utils.py:StyleRef.is_plain"
    status := .proven
    prop := ``w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_spec
    thm := some ``w15d_Lib__pyrepl_utils_py_StyleRef_is_plain_wp },
  { id := "bytecode-wp-w15d-Lib-antigravity-py-geohash"
    pyFile := "Lib/antigravity.py"
    pyFns := ["geohash"]
    statement := "Certified bytecode WP with E37 blind external spec (9/12 non-trivial mutants killed, 1 paths, sha256=bc79a285b5fadc80)."
    source := "Lib/antigravity.py:geohash"
    status := .proven
    prop := ``w15d_Lib_antigravity_py_geohash_spec
    thm := some ``w15d_Lib_antigravity_py_geohash_wp },
  { id := "bytecode-wp-w15d-Lib-curses-ascii-py--ctoi"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["_ctoi"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=ed69f626d16ba385)."
    source := "Lib/curses/ascii.py:_ctoi"
    status := .proven
    prop := ``w15d_Lib_curses_ascii_py__ctoi_spec
    thm := some ``w15d_Lib_curses_ascii_py__ctoi_wp },
  { id := "bytecode-wp-w15d-Lib-curses-ascii-py-isascii"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["isascii"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=c5213e12b2f86d12)."
    source := "Lib/curses/ascii.py:isascii"
    status := .proven
    prop := ``w15d_Lib_curses_ascii_py_isascii_spec
    thm := some ``w15d_Lib_curses_ascii_py_isascii_wp },
  { id := "bytecode-wp-w15d-Lib-curses-ascii-py-isblank"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["isblank"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=7dc521513074550c)."
    source := "Lib/curses/ascii.py:isblank"
    status := .proven
    prop := ``w15d_Lib_curses_ascii_py_isblank_spec
    thm := some ``w15d_Lib_curses_ascii_py_isblank_wp },
  { id := "bytecode-wp-w15d-Lib-curses-ascii-py-iscntrl"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["iscntrl"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 5 paths, sha256=b48addec142cbd67)."
    source := "Lib/curses/ascii.py:iscntrl"
    status := .proven
    prop := ``w15d_Lib_curses_ascii_py_iscntrl_spec
    thm := some ``w15d_Lib_curses_ascii_py_iscntrl_wp },
  { id := "bytecode-wp-w15d-Lib-curses-ascii-py-isdigit"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["isdigit"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=867226773afc524a)."
    source := "Lib/curses/ascii.py:isdigit"
    status := .proven
    prop := ``w15d_Lib_curses_ascii_py_isdigit_spec
    thm := some ``w15d_Lib_curses_ascii_py_isdigit_wp },
  { id := "bytecode-wp-w15d-Lib-curses-ascii-py-isgraph"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["isgraph"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=9a6b5baf05f13711)."
    source := "Lib/curses/ascii.py:isgraph"
    status := .proven
    prop := ``w15d_Lib_curses_ascii_py_isgraph_spec
    thm := some ``w15d_Lib_curses_ascii_py_isgraph_wp },
  { id := "bytecode-wp-w15d-Lib-curses-ascii-py-islower"
    pyFile := "Lib/curses/ascii.py"
    pyFns := ["islower"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=61f8b045b2722caa)."
    source := "Lib/curses/ascii.py:islower"
    status := .proven
    prop := ``w15d_Lib_curses_ascii_py_islower_spec
    thm := some ``w15d_Lib_curses_ascii_py_islower_wp }
]

end PyLean.Bytecode.Wave15d
