import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17bl): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17bl

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_code : Code :=
{
  name := "_fixoptions"
  qualname := "Chooser._fixoptions"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Ensure initialcolor is a tk color string.\n\nConvert initialcolor from a RGB triplet to a color string.\n", .str "initialcolor", .str "#%02x%02x%02x"]
  names := #["options", "isinstance", "tuple", "KeyError"]
  localsplusnames := #["self", "color"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 63, 65, 6, 0, 193, 6, 11, 65, 21, 3, 193, 20, 1, 65, 21, 3]
}

def w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt17 : Rt) (arg0 a2 res3 g5 g7 call9 res13 a16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (.str "initialcolor") (rt1) = .ok res3 rt4) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "tuple" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g5) (rt8) = .ok none (rt8)) →
    (isFunction (g5) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [res3, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ ctx, om.binaryOp ctx 6 (.str "#%02x%02x%02x") (res3) (rt12) = .ok res13 rt14) →
    (∀ ctx, om.getAttr ctx (arg0) "options" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.setItem ctx (a16) (.str "initialcolor") (res13) (rt15) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 rt12 : Rt) (arg0 a2 res3 g5 g7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 26 (a2) (.str "initialcolor") (rt1) = .ok res3 rt4) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "tuple" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g5) (rt8) = .ok none (rt8)) →
    (isFunction (g5) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [res3, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_wp : w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_spec := by
  unfold w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_code (k_2 : Val) : Code :=
{
  name := "_fixresult"
  qualname := "Chooser._fixresult"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Adjust result returned from call to tk_chooseColor.\n\nReturn both an RGB tuple of ints in the range (0, 255) and the\ntk color string in the form #rrggbb.\n", .int (256), k_2]
  names := #["str", "winfo_rgb"]
  localsplusnames := #["self", "widget", "result", "r", "g", "b"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (k_2) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt17 rt19 rt21 rt23 rt25 rt27 : Rt) (k_2 arg2 g3 call5 arg1 m10 self11 call12 u14 u15 u16 res18 res20 res22 g24 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg2]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (arg1) "winfo_rgb" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg2]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call12) 3 none : RM (List Val)) (rt13) = .ok [u14, u15, u16] rt17) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 2 (u14) (.int (256)) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.binaryOp ctx 2 (u15) (.int (256)) (rt19) = .ok res20 rt21) →
    (∀ ctx, om.binaryOp ctx 2 (u16) (.int (256)) (rt21) = .ok res22 rt23) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt23 with heap := (rt23).heap.push (.tuple ([res18, res20, res22] : List Val).toArray) } → loadGlobal e "str" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg2]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.ref (rt27).heap.size) { { rt27 with heap := (rt27).heap.push (.tuple ([.ref (rt23).heap.size, call26] : List Val).toArray) } with pyRecursionRemaining := ({ rt27 with heap := (rt27).heap.push (.tuple ([.ref (rt23).heap.size, call26] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (k_2 arg2 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg2]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (k_2) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_wp : w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_spec := by
  unfold w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_commondialog_py_Dialog___init___code : Code :=
{
  name := "__init__"
  qualname := "Dialog.__init__"
  flags := 134217739
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none, .str "parent"]
  names := #["get", "master", "options"]
  localsplusnames := #["self", "master", "options"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_commondialog_py_Dialog___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_commondialog_py_Dialog___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg2) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt7 : Rt) (arg1 arg2 m2 self3 call4 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_commondialog_py_Dialog___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg2) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "parent"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "master" (call4) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "options" (arg2) (rt6) = .ok () rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_commondialog_py_Dialog___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "master" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 24 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_commondialog_py_Dialog___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "master" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "options" (arg2) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_commondialog_py_Dialog___init___wp : w17bl_Lib_tkinter_commondialog_py_Dialog___init___spec := by
  unfold w17bl_Lib_tkinter_commondialog_py_Dialog___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_dnd_py_Icon_attach_code (k_2 : Val) (k_4 : Val) : Code :=
{
  name := "attach"
  qualname := "Icon.attach"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none, .str "raised", k_2, .str "nw", k_4, .str "<ButtonPress>"]
  names := #["canvas", "coords", "id", "detach", "tkinter", "Label", "name", "create_window", "label", "bind", "press"]
  localsplusnames := #["self", "canvas", "x", "y", "label", "id"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_dnd_py_Icon_attach_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_4 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_dnd_py_Icon_attach_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt11 : Rt) (k_2 k_4 arg1 arg0 a2 a4 m6 self7 a9 arg2 arg3 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_dnd_py_Icon_attach_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "coords" (rt3) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "id" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9, arg2, arg3]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 : Rt) (k_2 k_4 arg1 arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_dnd_py_Icon_attach_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" (rt1) = .ok a4 rt3) →
    (a4 = .none) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt13 rt14 rt19 rt20 rt21 rt22 rt23 rt26 rt29 : Rt) (k_2 k_4 arg1 arg0 a2 a4 g5 a8 a10 callkw12 m15 self16 arg2 arg3 callkw18 m24 self25 a27 call28 : Val) (kw11 kw17 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_dnd_py_Icon_attach_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" (rt1) = .ok a4 rt3) →
    (a4 = .none) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "tkinter" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "Label" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt7) = .ok a10 rt9) →
    (kwNames (k_2) (rt9) = .ok kw11 (rt9)) →
    (methodParts (a8) (rt9) = .ok none (rt9)) →
    (isFunction (a8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a8) (withSelf (.null) [arg1, a10, Val.int 2, .str "raised"]) kw11 (rt9) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "create_window" (rt13) = .ok (m15, self16) rt14) →
    (kwNames (k_4) (rt14) = .ok kw17 (rt14)) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg2, arg3, callkw12, .str "nw"]) kw17 (rt14) = .ok callkw18 rt19) →
    (rt19.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "canvas" (arg1) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "label" (callkw12) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "id" (callkw18) (rt21) = .ok () rt22) →
    (∀ ctx, om.getMethod ctx (callkw12) "bind" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "press" (rt23) = .ok a27 rt26) →
    (methodParts (m24) (rt26) = .ok none (rt26)) →
    (isFunction (m24) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [.str "<ButtonPress>", a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 : Rt) (k_2 k_4 arg1 arg0 a2 a4 m6 self7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_dnd_py_Icon_attach_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" (rt1) = .ok a4 rt3) →
    (a4 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "detach" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (arg1 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt11 rt12 rt14 rt18 rt19 rt24 rt25 rt26 rt27 rt28 rt31 rt34 : Rt) (k_2 k_4 arg1 arg0 a2 a4 m6 self7 call8 g10 a13 a15 callkw17 m20 self21 arg2 arg3 callkw23 m29 self30 a32 call33 : Val) (kw16 kw22 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_dnd_py_Icon_attach_code k_2 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (((((if pyIs (rt1) (arg1) (a2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "canvas" (rt1) = .ok a4 rt3) →
    (a4 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "detach" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (arg1 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "tkinter" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (g10) "Label" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt12) = .ok a15 rt14) →
    (kwNames (k_2) (rt14) = .ok kw16 (rt14)) →
    (methodParts (a13) (rt14) = .ok none (rt14)) →
    (isFunction (a13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (a13) (withSelf (.null) [arg1, a15, Val.int 2, .str "raised"]) kw16 (rt14) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "create_window" (rt18) = .ok (m20, self21) rt19) →
    (kwNames (k_4) (rt19) = .ok kw22 (rt19)) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg2, arg3, callkw17, .str "nw"]) kw22 (rt19) = .ok callkw23 rt24) →
    (rt24.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "canvas" (arg1) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "label" (callkw17) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "id" (callkw23) (rt26) = .ok () rt27) →
    (∀ ctx, om.getMethod ctx (callkw17) "bind" (rt27) = .ok (m29, self30) rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "press" (rt28) = .ok a32 rt31) →
    (methodParts (m29) (rt31) = .ok none (rt31)) →
    (isFunction (m29) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [.str "<ButtonPress>", a32]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_dnd_py_Icon_attach_wp : w17bl_Lib_tkinter_dnd_py_Icon_attach_spec := by
  unfold w17bl_Lib_tkinter_dnd_py_Icon_attach_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_code (k_5 : Val) (k_6 : Val) : Code :=
{
  name := "ok_command"
  qualname := "SaveFileDialog.ok_command"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.none, .str "Overwrite Existing File Question", .str "Overwrite existing file ", .str "?", .str "questhead", k_5, k_6]
  names := #["get_selection", "os", "path", "exists", "isdir", "master", "bell", "Dialog", "top", "num", "split", "quit"]
  localsplusnames := #["self", "file", "d", "head", "tail"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 118 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .JUMP_FORWARD, arg := 98 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_5 k_6 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_selection" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt14 rt16 rt18 rt19 rt21 rt25 rt27 rt28 rt30 rt34 : Rt) (k_5 k_6 arg0 m2 self3 call4 g6 a9 m11 self12 call13 g17 a20 m22 self23 call24 a29 m31 self32 call33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_selection" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "os" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "path" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "exists" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [call4]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "os" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "path" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "isdir" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call4]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "master" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getMethod ctx (a29) "bell" (rt28) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) []) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt14 rt16 rt18 rt19 rt21 rt25 rt28 rt30 rt31 rt33 rt37 rt39 rt40 rt44 : Rt) (k_5 k_6 arg0 m2 self3 call4 g6 a9 m11 self12 call13 g17 a20 m22 self23 call24 u26 u27 g29 a32 m34 self35 call36 m41 self42 call43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_selection" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "os" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "path" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "exists" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [call4]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "os" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "path" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "split" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call4]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call24) 2 none : RM (List Val)) (rt25) = .ok [u26, u27] rt28) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "os" r = .ok g29 { r with rt := rt30 }) →
    (∀ ctx, om.getAttr ctx (g29) "path" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getMethod ctx (a32) "isdir" (rt31) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [u26]) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call36) (rt37) = .ok true rt39) →
    (∀ ctx, om.getMethod ctx (arg0) "quit" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [call4]) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt14 rt16 rt18 rt19 rt21 rt25 rt28 rt30 rt31 rt33 rt37 rt39 rt40 rt42 rt46 : Rt) (k_5 k_6 arg0 m2 self3 call4 g6 a9 m11 self12 call13 g17 a20 m22 self23 call24 u26 u27 g29 a32 m34 self35 call36 a41 m43 self44 call45 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_code k_5 k_6) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_selection" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "os" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "path" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "exists" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [call4]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "os" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (g17) "path" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "split" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call4]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call24) 2 none : RM (List Val)) (rt25) = .ok [u26, u27] rt28) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "os" r = .ok g29 { r with rt := rt30 }) →
    (∀ ctx, om.getAttr ctx (g29) "path" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getMethod ctx (a32) "isdir" (rt31) = .ok (m34, self35) rt33) →
    (methodParts (m34) (rt33) = .ok none (rt33)) →
    (isFunction (m34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m34) (withSelf (self35) [u26]) [] (rt33) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call36) (rt37) = .ok false rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "master" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.getMethod ctx (a41) "bell" (rt40) = .ok (m43, self44) rt42) →
    (methodParts (m43) (rt42) = .ok none (rt42)) →
    (isFunction (m43) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m43) (withSelf (self44) []) [] (rt42) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_wp : w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_spec := by
  unfold w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_code : Code :=
{
  name := "_fixoptions"
  qualname := "_Dialog._fixoptions"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "filetypes"]
  names := #["tuple", "options", "KeyError"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 41, 46, 0, 174, 11, 61, 3, 188, 1, 61, 3]
}

def w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt9 rt11 : Rt) (g1 arg0 a4 res5 call7 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tuple" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "options" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 26 (a4) (.str "filetypes") (rt3) = .ok res5 rt6) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [res5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "options" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setItem ctx (a10) (.str "filetypes") (call7) (rt9) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tuple" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "tuple" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "KeyError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_wp : w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_spec := by
  unfold w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_font_py_Font__set_code : Code :=
{
  name := "_set"
  qualname := "Font._set"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "-"]
  names := #["items", "append", "str", "tuple"]
  localsplusnames := #["self", "kw", "options", "k", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 57 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_font_py_Font__set_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt11 rt13 : Rt) (arg1 m2 self3 call4 it6 idx7 g10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "tuple" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt14 rt15 rt19 rt21 rt22 rt26 rt28 rt30 rt31 rt33 rt35 : Rt) (arg1 m2 self3 call4 it6 idx7 item9 idx10 u12 u13 m16 self17 res18 call20 m23 self24 g25 call27 call29 g32 call34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.binaryOp ctx 0 (.str "-") (u12) (rt15) = .ok res18 rt19) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [res18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt21) = .ok (m23, self24) rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "str" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [u13]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (methodParts (m23) (rt28) = .ok none (rt28)) →
    (isFunction (m23) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [call27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ((rt30).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt30) = .ok none rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "tuple" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call34) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_font_py_Font__set_wp : w17bl_Lib_tkinter_font_py_Font__set_spec := by
  unfold w17bl_Lib_tkinter_font_py_Font__set_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_font_py_Font__get_code : Code :=
{
  name := "_get"
  qualname := "Font._get"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "-"]
  names := #["append", "tuple"]
  localsplusnames := #["self", "args", "options", "k"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_font_py_Font__get_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 rt6 rt8 : Rt) (arg1 it1 idx2 g5 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "tuple" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt7 rt11 rt13 rt14 rt16 rt18 : Rt) (arg1 it1 idx2 item4 idx5 m8 self9 res10 call12 g15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt6) = .ok (m8, self9) rt7) →
    (∀ ctx, om.binaryOp ctx 0 (.str "-") (item4) (rt7) = .ok res10 rt11) →
    (methodParts (m8) (rt11) = .ok none (rt11)) →
    (isFunction (m8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [res10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ((rt13).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "tuple" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_font_py_Font__get_wp : w17bl_Lib_tkinter_font_py_Font__get_spec := by
  unfold w17bl_Lib_tkinter_font_py_Font__get_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_font_py_Font__mkdict_code (k_1 : Val) : Code :=
{
  name := "_mkdict"
  qualname := "Font._mkdict"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.int (0), k_1]
  names := #["range", "len"]
  localsplusnames := #["self", "args", "options", "i"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_font_py_Font__mkdict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (k_1 mp1 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__mkdict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "range" r = .error (.exc ev4) { r with rt := rt5 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt14 rt15 : Rt) (k_1 mp1 g4 g6 arg1 call8 call10 it12 idx13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__mkdict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "range" r = .ok g4 { r with rt := rt5 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "len" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (g6) (rt7) = .ok none (rt7)) →
    (isFunction (g6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg1]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g4) (rt9) = .ok none (rt9)) →
    (isFunction (g4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [Val.int 0, call8, Val.int 2]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call10) : RM (List Val)) (rt11) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (mp1) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt14 rt17 rt19 rt21 rt23 rt25 rt26 rt27 : Rt) (k_1 mp1 g4 g6 arg1 call8 call10 it12 idx13 item15 idx16 res18 res20 res22 res24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font__mkdict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "range" r = .ok g4 { r with rt := rt5 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "len" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (g6) (rt7) = .ok none (rt7)) →
    (isFunction (g6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [arg1]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g4) (rt9) = .ok none (rt9)) →
    (isFunction (g4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [Val.int 0, call8, Val.int 2]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call10) : RM (List Val)) (rt11) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok (some (item15, idx16)) rt17) →
    (3 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (item15) (Val.int 1) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (res18) (rt19) = .ok res20 rt21) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (item15) (rt21) = .ok res22 rt23) →
    (∀ ctx, om.binaryOp ctx 26 (res22) (k_1) (rt23) = .ok res24 rt25) →
    (∀ ctx, om.setItem ctx (mp1) (res24) (res20) (rt25) = .ok () rt26) →
    ((rt26).pendingExc = .null) →
    (∀ e, (virtualNext e (it12) (idx16) : RM (Option (Val × Val))) (rt26) = .ok none rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (mp1) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_font_py_Font__mkdict_wp : w17bl_Lib_tkinter_font_py_Font__mkdict_spec := by
  unfold w17bl_Lib_tkinter_font_py_Font__mkdict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_font_py_Font___del___code : Code :=
{
  name := "__del__"
  qualname := "Font.__del__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "font", .str "delete"]
  names := #["delete_font", "_call", "name", "Exception"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 47, 54, 0, 182, 11, 65, 5, 3, 193, 4, 1, 65, 5, 3]
}

def w17bl_Lib_tkinter_font_py_Font___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt11 : Rt) (arg0 a2 m6 self7 a9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "delete_font" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "_call" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "name" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.str "font", .str "delete", a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "delete_font" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "delete_font" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_font_py_Font___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "delete_font" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "Exception" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_font_py_Font___del___wp : w17bl_Lib_tkinter_font_py_Font___del___spec := by
  unfold w17bl_Lib_tkinter_font_py_Font___del___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___code (k_0 : Val) (k_2 : Val) (k_3 : Val) (k_5 : Val) (k_6 : Val) (k_7 : Val) (k_8 : Val) : Code :=
{
  name := "__init__"
  qualname := "SimpleDialog.__init__"
  flags := 134217731
  argcount := 8
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 11
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[k_0, .int (400), k_2, k_3, .str "<Return>", k_5, k_6, k_7, k_8, .str "WM_DELETE_WINDOW"]
  names := #["Toplevel", "root", "title", "iconname", "_setup_dialog", "Message", "message", "pack", "BOTH", "Frame", "frame", "num", "cancel", "default", "bind", "return_event", "range", "len", "Button", "config", "RIDGE", "LEFT", "protocol", "wm_delete_window", "transient", "_place_window"]
  localsplusnames := #["self", "master", "text", "buttons", "default", "cancel", "title", "class_", "num", "s", "b"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 23 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 16 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 96 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 56 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_GLOBAL, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 8 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 5 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 1 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 10 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 132 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_ATTR, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 8 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 98 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 49 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 k_2 k_3 k_5 k_6 k_7 k_8 arg7 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___code k_0 k_2 k_3 k_5 k_6 k_7 k_8) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[7]? = some arg7 →
    (∀ ctx, om.isTrue ctx (arg7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt8 rt10 rt11 rt13 rt17 rt18 rt20 rt24 rt26 rt27 rt30 rt32 rt33 rt37 rt38 rt39 rt41 rt45 rt48 rt50 rt51 rt54 rt55 rt56 rt58 rt62 rt63 rt64 rt65 rt66 rt68 rt71 rt74 rt76 rt78 rt80 rt82 rt85 rt86 rt87 rt89 rt92 rt95 rt96 rt98 rt102 rt104 rt105 rt108 : Rt) (k_0 k_2 k_3 k_5 k_6 k_7 k_8 arg7 g3 arg1 callkw6 arg0 arg6 a12 m14 self15 call16 a19 m21 self22 call23 g25 a28 call29 g31 a34 arg2 callkw36 a40 m42 self43 g44 callkw47 g49 a52 call53 a57 m59 self60 call61 arg4 arg5 a67 m69 self70 a72 call73 g75 g77 arg3 call79 call81 it83 idx84 a88 m90 self91 a93 call94 a97 m99 self100 call101 g103 a106 call107 : Val) (kw5 kw35 kw46 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___code k_0 k_2 k_3 k_5 k_6 k_7 k_8) →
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
    (∀ ctx, om.isTrue ctx (arg7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Toplevel" r = .ok g3 { r with rt := rt4 }) →
    (kwNames (k_0) (rt4) = .ok kw5 (rt4)) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1, arg7]) kw5 (rt4) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "root" (callkw6) (rt7) = .ok () rt8) →
    (∀ ctx, om.isTrue ctx (arg6) (rt8) = .ok true rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "title" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg6]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getMethod ctx (a19) "iconname" (rt18) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [arg6]) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_setup_dialog" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt26) = .ok a28 rt27) →
    (methodParts (g25) (rt27) = .ok none (rt27)) →
    (isFunction (g25) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [a28]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "Message" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt32) = .ok a34 rt33) →
    (kwNames (k_2) (rt33) = .ok kw35 (rt33)) →
    (methodParts (g31) (rt33) = .ok none (rt33)) →
    (isFunction (g31) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) [a34, arg2, .int (400)]) kw35 (rt33) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "message" (callkw36) (rt37) = .ok () rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "message" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.getMethod ctx (a40) "pack" (rt39) = .ok (m42, self43) rt41) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "BOTH" r = .ok g44 { r with rt := rt45 }) →
    (kwNames (k_3) (rt45) = .ok kw46 (rt45)) →
    (methodParts (m42) (rt45) = .ok none (rt45)) →
    (isFunction (m42) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) [Val.int 1, g44]) kw46 (rt45) = .ok callkw47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "Frame" r = .ok g49 { r with rt := rt50 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt50) = .ok a52 rt51) →
    (methodParts (g49) (rt51) = .ok none (rt51)) →
    (isFunction (g49) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (g49) (withSelf (.null) [a52]) [] (rt51) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "frame" (call53) (rt54) = .ok () rt55) →
    (∀ ctx, om.getAttr ctx (arg0) "frame" (rt55) = .ok a57 rt56) →
    (∀ ctx, om.getMethod ctx (a57) "pack" (rt56) = .ok (m59, self60) rt58) →
    (methodParts (m59) (rt58) = .ok none (rt58)) →
    (isFunction (m59) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m59) (withSelf (self60) []) [] (rt58) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "num" (arg4) (rt62) = .ok () rt63) →
    (∀ ctx, om.setAttr ctx (arg0) "cancel" (arg5) (rt63) = .ok () rt64) →
    (∀ ctx, om.setAttr ctx (arg0) "default" (arg4) (rt64) = .ok () rt65) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt65) = .ok a67 rt66) →
    (∀ ctx, om.getMethod ctx (a67) "bind" (rt66) = .ok (m69, self70) rt68) →
    (∀ ctx, om.getAttr ctx (arg0) "return_event" (rt68) = .ok a72 rt71) →
    (methodParts (m69) (rt71) = .ok none (rt71)) →
    (isFunction (m69) (rt71) = .ok false (rt71)) →
    (∀ ctx, om.call ctx (m69) (withSelf (self70) [.str "<Return>", a72]) [] (rt71) = .ok call73 rt74) →
    (rt74.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt74 → loadGlobal e "range" r = .ok g75 { r with rt := rt76 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt76 → loadGlobal e "len" r = .ok g77 { r with rt := rt78 }) →
    (methodParts (g77) (rt78) = .ok none (rt78)) →
    (isFunction (g77) (rt78) = .ok false (rt78)) →
    (∀ ctx, om.call ctx (g77) (withSelf (.null) [arg3]) [] (rt78) = .ok call79 rt80) →
    (rt80.pendingExc = .null) →
    (methodParts (g75) (rt80) = .ok none (rt80)) →
    (isFunction (g75) (rt80) = .ok false (rt80)) →
    (∀ ctx, om.call ctx (g75) (withSelf (.null) [call79]) [] (rt80) = .ok call81 rt82) →
    (rt82.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call81) : RM (List Val)) (rt82) = .ok [it83, idx84] rt85) →
    (∀ e, (virtualNext e (it83) (idx84) : RM (Option (Val × Val))) (rt85) = .ok none rt86) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt86) = .ok a88 rt87) →
    (∀ ctx, om.getMethod ctx (a88) "protocol" (rt87) = .ok (m90, self91) rt89) →
    (∀ ctx, om.getAttr ctx (arg0) "wm_delete_window" (rt89) = .ok a93 rt92) →
    (methodParts (m90) (rt92) = .ok none (rt92)) →
    (isFunction (m90) (rt92) = .ok false (rt92)) →
    (∀ ctx, om.call ctx (m90) (withSelf (self91) [.str "WM_DELETE_WINDOW", a93]) [] (rt92) = .ok call94 rt95) →
    (rt95.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt95) = .ok a97 rt96) →
    (∀ ctx, om.getMethod ctx (a97) "transient" (rt96) = .ok (m99, self100) rt98) →
    (methodParts (m99) (rt98) = .ok none (rt98)) →
    (isFunction (m99) (rt98) = .ok false (rt98)) →
    (∀ ctx, om.call ctx (m99) (withSelf (self100) [arg1]) [] (rt98) = .ok call101 rt102) →
    (rt102.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt102 → loadGlobal e "_place_window" r = .ok g103 { r with rt := rt104 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt104) = .ok a106 rt105) →
    (methodParts (g103) (rt105) = .ok none (rt105)) →
    (isFunction (g103) (rt105) = .ok false (rt105)) →
    (∀ ctx, om.call ctx (g103) (withSelf (.null) [a106, arg1]) [] (rt105) = .ok call107 rt108) →
    (rt108.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 106) f none rt = .ok (.none) { rt108 with pyRecursionRemaining := (rt108).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt8 rt10 rt12 rt13 rt16 rt18 rt19 rt23 rt24 rt25 rt27 rt31 rt34 rt36 rt37 rt40 rt41 rt42 rt44 rt48 rt49 rt50 rt51 rt52 rt54 rt57 rt60 rt62 rt64 rt66 rt68 rt71 rt72 rt73 rt75 rt78 rt81 rt82 rt84 rt88 rt90 rt91 rt94 : Rt) (k_0 k_2 k_3 k_5 k_6 k_7 k_8 arg7 g3 arg1 callkw6 arg0 arg6 g11 a14 call15 g17 a20 arg2 callkw22 a26 m28 self29 g30 callkw33 g35 a38 call39 a43 m45 self46 call47 arg4 arg5 a53 m55 self56 a58 call59 g61 g63 arg3 call65 call67 it69 idx70 a74 m76 self77 a79 call80 a83 m85 self86 call87 g89 a92 call93 : Val) (kw5 kw21 kw32 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___code k_0 k_2 k_3 k_5 k_6 k_7 k_8) →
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
    (∀ ctx, om.isTrue ctx (arg7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Toplevel" r = .ok g3 { r with rt := rt4 }) →
    (kwNames (k_0) (rt4) = .ok kw5 (rt4)) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1, arg7]) kw5 (rt4) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "root" (callkw6) (rt7) = .ok () rt8) →
    (∀ ctx, om.isTrue ctx (arg6) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_setup_dialog" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt12) = .ok a14 rt13) →
    (methodParts (g11) (rt13) = .ok none (rt13)) →
    (isFunction (g11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "Message" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt18) = .ok a20 rt19) →
    (kwNames (k_2) (rt19) = .ok kw21 (rt19)) →
    (methodParts (g17) (rt19) = .ok none (rt19)) →
    (isFunction (g17) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [a20, arg2, .int (400)]) kw21 (rt19) = .ok callkw22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "message" (callkw22) (rt23) = .ok () rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "message" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "pack" (rt25) = .ok (m28, self29) rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "BOTH" r = .ok g30 { r with rt := rt31 }) →
    (kwNames (k_3) (rt31) = .ok kw32 (rt31)) →
    (methodParts (m28) (rt31) = .ok none (rt31)) →
    (isFunction (m28) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [Val.int 1, g30]) kw32 (rt31) = .ok callkw33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "Frame" r = .ok g35 { r with rt := rt36 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt36) = .ok a38 rt37) →
    (methodParts (g35) (rt37) = .ok none (rt37)) →
    (isFunction (g35) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g35) (withSelf (.null) [a38]) [] (rt37) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "frame" (call39) (rt40) = .ok () rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "frame" (rt41) = .ok a43 rt42) →
    (∀ ctx, om.getMethod ctx (a43) "pack" (rt42) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) []) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "num" (arg4) (rt48) = .ok () rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "cancel" (arg5) (rt49) = .ok () rt50) →
    (∀ ctx, om.setAttr ctx (arg0) "default" (arg4) (rt50) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.getMethod ctx (a53) "bind" (rt52) = .ok (m55, self56) rt54) →
    (∀ ctx, om.getAttr ctx (arg0) "return_event" (rt54) = .ok a58 rt57) →
    (methodParts (m55) (rt57) = .ok none (rt57)) →
    (isFunction (m55) (rt57) = .ok false (rt57)) →
    (∀ ctx, om.call ctx (m55) (withSelf (self56) [.str "<Return>", a58]) [] (rt57) = .ok call59 rt60) →
    (rt60.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt60 → loadGlobal e "range" r = .ok g61 { r with rt := rt62 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt62 → loadGlobal e "len" r = .ok g63 { r with rt := rt64 }) →
    (methodParts (g63) (rt64) = .ok none (rt64)) →
    (isFunction (g63) (rt64) = .ok false (rt64)) →
    (∀ ctx, om.call ctx (g63) (withSelf (.null) [arg3]) [] (rt64) = .ok call65 rt66) →
    (rt66.pendingExc = .null) →
    (methodParts (g61) (rt66) = .ok none (rt66)) →
    (isFunction (g61) (rt66) = .ok false (rt66)) →
    (∀ ctx, om.call ctx (g61) (withSelf (.null) [call65]) [] (rt66) = .ok call67 rt68) →
    (rt68.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call67) : RM (List Val)) (rt68) = .ok [it69, idx70] rt71) →
    (∀ e, (virtualNext e (it69) (idx70) : RM (Option (Val × Val))) (rt71) = .ok none rt72) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt72) = .ok a74 rt73) →
    (∀ ctx, om.getMethod ctx (a74) "protocol" (rt73) = .ok (m76, self77) rt75) →
    (∀ ctx, om.getAttr ctx (arg0) "wm_delete_window" (rt75) = .ok a79 rt78) →
    (methodParts (m76) (rt78) = .ok none (rt78)) →
    (isFunction (m76) (rt78) = .ok false (rt78)) →
    (∀ ctx, om.call ctx (m76) (withSelf (self77) [.str "WM_DELETE_WINDOW", a79]) [] (rt78) = .ok call80 rt81) →
    (rt81.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt81) = .ok a83 rt82) →
    (∀ ctx, om.getMethod ctx (a83) "transient" (rt82) = .ok (m85, self86) rt84) →
    (methodParts (m85) (rt84) = .ok none (rt84)) →
    (isFunction (m85) (rt84) = .ok false (rt84)) →
    (∀ ctx, om.call ctx (m85) (withSelf (self86) [arg1]) [] (rt84) = .ok call87 rt88) →
    (rt88.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt88 → loadGlobal e "_place_window" r = .ok g89 { r with rt := rt90 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt90) = .ok a92 rt91) →
    (methodParts (g89) (rt91) = .ok none (rt91)) →
    (isFunction (g89) (rt91) = .ok false (rt91)) →
    (∀ ctx, om.call ctx (g89) (withSelf (.null) [a92, arg1]) [] (rt91) = .ok call93 rt94) →
    (rt94.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 93) f none rt = .ok (.none) { rt94 with pyRecursionRemaining := (rt94).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt10 rt12 rt16 rt17 rt19 rt23 rt25 rt26 rt29 rt31 rt32 rt36 rt37 rt38 rt40 rt44 rt47 rt49 rt50 rt53 rt54 rt55 rt57 rt61 rt62 rt63 rt64 rt65 rt67 rt70 rt73 rt75 rt77 rt79 rt81 rt84 rt85 rt86 rt88 rt91 rt94 rt95 rt97 rt101 rt103 rt104 rt107 : Rt) (k_0 k_2 k_3 k_5 k_6 k_7 k_8 arg7 g3 arg1 call5 arg0 arg6 a11 m13 self14 call15 a18 m20 self21 call22 g24 a27 call28 g30 a33 arg2 callkw35 a39 m41 self42 g43 callkw46 g48 a51 call52 a56 m58 self59 call60 arg4 arg5 a66 m68 self69 a71 call72 g74 g76 arg3 call78 call80 it82 idx83 a87 m89 self90 a92 call93 a96 m98 self99 call100 g102 a105 call106 : Val) (kw34 kw45 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___code k_0 k_2 k_3 k_5 k_6 k_7 k_8) →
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
    (∀ ctx, om.isTrue ctx (arg7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Toplevel" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "root" (call5) (rt6) = .ok () rt7) →
    (∀ ctx, om.isTrue ctx (arg6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "title" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg6]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getMethod ctx (a18) "iconname" (rt17) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg6]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt23 → loadGlobal e "_setup_dialog" r = .ok g24 { r with rt := rt25 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt25) = .ok a27 rt26) →
    (methodParts (g24) (rt26) = .ok none (rt26)) →
    (isFunction (g24) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "Message" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt31) = .ok a33 rt32) →
    (kwNames (k_2) (rt32) = .ok kw34 (rt32)) →
    (methodParts (g30) (rt32) = .ok none (rt32)) →
    (isFunction (g30) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g30) (withSelf (.null) [a33, arg2, .int (400)]) kw34 (rt32) = .ok callkw35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "message" (callkw35) (rt36) = .ok () rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "message" (rt37) = .ok a39 rt38) →
    (∀ ctx, om.getMethod ctx (a39) "pack" (rt38) = .ok (m41, self42) rt40) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt40 → loadGlobal e "BOTH" r = .ok g43 { r with rt := rt44 }) →
    (kwNames (k_3) (rt44) = .ok kw45 (rt44)) →
    (methodParts (m41) (rt44) = .ok none (rt44)) →
    (isFunction (m41) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [Val.int 1, g43]) kw45 (rt44) = .ok callkw46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt47 → loadGlobal e "Frame" r = .ok g48 { r with rt := rt49 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt49) = .ok a51 rt50) →
    (methodParts (g48) (rt50) = .ok none (rt50)) →
    (isFunction (g48) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (g48) (withSelf (.null) [a51]) [] (rt50) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "frame" (call52) (rt53) = .ok () rt54) →
    (∀ ctx, om.getAttr ctx (arg0) "frame" (rt54) = .ok a56 rt55) →
    (∀ ctx, om.getMethod ctx (a56) "pack" (rt55) = .ok (m58, self59) rt57) →
    (methodParts (m58) (rt57) = .ok none (rt57)) →
    (isFunction (m58) (rt57) = .ok false (rt57)) →
    (∀ ctx, om.call ctx (m58) (withSelf (self59) []) [] (rt57) = .ok call60 rt61) →
    (rt61.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "num" (arg4) (rt61) = .ok () rt62) →
    (∀ ctx, om.setAttr ctx (arg0) "cancel" (arg5) (rt62) = .ok () rt63) →
    (∀ ctx, om.setAttr ctx (arg0) "default" (arg4) (rt63) = .ok () rt64) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt64) = .ok a66 rt65) →
    (∀ ctx, om.getMethod ctx (a66) "bind" (rt65) = .ok (m68, self69) rt67) →
    (∀ ctx, om.getAttr ctx (arg0) "return_event" (rt67) = .ok a71 rt70) →
    (methodParts (m68) (rt70) = .ok none (rt70)) →
    (isFunction (m68) (rt70) = .ok false (rt70)) →
    (∀ ctx, om.call ctx (m68) (withSelf (self69) [.str "<Return>", a71]) [] (rt70) = .ok call72 rt73) →
    (rt73.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt73 → loadGlobal e "range" r = .ok g74 { r with rt := rt75 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt75 → loadGlobal e "len" r = .ok g76 { r with rt := rt77 }) →
    (methodParts (g76) (rt77) = .ok none (rt77)) →
    (isFunction (g76) (rt77) = .ok false (rt77)) →
    (∀ ctx, om.call ctx (g76) (withSelf (.null) [arg3]) [] (rt77) = .ok call78 rt79) →
    (rt79.pendingExc = .null) →
    (methodParts (g74) (rt79) = .ok none (rt79)) →
    (isFunction (g74) (rt79) = .ok false (rt79)) →
    (∀ ctx, om.call ctx (g74) (withSelf (.null) [call78]) [] (rt79) = .ok call80 rt81) →
    (rt81.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call80) : RM (List Val)) (rt81) = .ok [it82, idx83] rt84) →
    (∀ e, (virtualNext e (it82) (idx83) : RM (Option (Val × Val))) (rt84) = .ok none rt85) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt85) = .ok a87 rt86) →
    (∀ ctx, om.getMethod ctx (a87) "protocol" (rt86) = .ok (m89, self90) rt88) →
    (∀ ctx, om.getAttr ctx (arg0) "wm_delete_window" (rt88) = .ok a92 rt91) →
    (methodParts (m89) (rt91) = .ok none (rt91)) →
    (isFunction (m89) (rt91) = .ok false (rt91)) →
    (∀ ctx, om.call ctx (m89) (withSelf (self90) [.str "WM_DELETE_WINDOW", a92]) [] (rt91) = .ok call93 rt94) →
    (rt94.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt94) = .ok a96 rt95) →
    (∀ ctx, om.getMethod ctx (a96) "transient" (rt95) = .ok (m98, self99) rt97) →
    (methodParts (m98) (rt97) = .ok none (rt97)) →
    (isFunction (m98) (rt97) = .ok false (rt97)) →
    (∀ ctx, om.call ctx (m98) (withSelf (self99) [arg1]) [] (rt97) = .ok call100 rt101) →
    (rt101.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt101 → loadGlobal e "_place_window" r = .ok g102 { r with rt := rt103 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt103) = .ok a105 rt104) →
    (methodParts (g102) (rt104) = .ok none (rt104)) →
    (isFunction (g102) (rt104) = .ok false (rt104)) →
    (∀ ctx, om.call ctx (g102) (withSelf (.null) [a105, arg1]) [] (rt104) = .ok call106 rt107) →
    (rt107.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 103) f none rt = .ok (.none) { rt107 with pyRecursionRemaining := (rt107).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt11 rt12 rt15 rt17 rt18 rt22 rt23 rt24 rt26 rt30 rt33 rt35 rt36 rt39 rt40 rt41 rt43 rt47 rt48 rt49 rt50 rt51 rt53 rt56 rt59 rt61 rt63 rt65 rt67 rt70 rt71 rt72 rt74 rt77 rt80 rt81 rt83 rt87 rt89 rt90 rt93 : Rt) (k_0 k_2 k_3 k_5 k_6 k_7 k_8 arg7 g3 arg1 call5 arg0 arg6 g10 a13 call14 g16 a19 arg2 callkw21 a25 m27 self28 g29 callkw32 g34 a37 call38 a42 m44 self45 call46 arg4 arg5 a52 m54 self55 a57 call58 g60 g62 arg3 call64 call66 it68 idx69 a73 m75 self76 a78 call79 a82 m84 self85 call86 g88 a91 call92 : Val) (kw20 kw31 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___code k_0 k_2 k_3 k_5 k_6 k_7 k_8) →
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
    (∀ ctx, om.isTrue ctx (arg7) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Toplevel" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "root" (call5) (rt6) = .ok () rt7) →
    (∀ ctx, om.isTrue ctx (arg6) (rt7) = .ok false rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_setup_dialog" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt11) = .ok a13 rt12) →
    (methodParts (g10) (rt12) = .ok none (rt12)) →
    (isFunction (g10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [a13]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "Message" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt17) = .ok a19 rt18) →
    (kwNames (k_2) (rt18) = .ok kw20 (rt18)) →
    (methodParts (g16) (rt18) = .ok none (rt18)) →
    (isFunction (g16) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [a19, arg2, .int (400)]) kw20 (rt18) = .ok callkw21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "message" (callkw21) (rt22) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "message" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "pack" (rt24) = .ok (m27, self28) rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "BOTH" r = .ok g29 { r with rt := rt30 }) →
    (kwNames (k_3) (rt30) = .ok kw31 (rt30)) →
    (methodParts (m27) (rt30) = .ok none (rt30)) →
    (isFunction (m27) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [Val.int 1, g29]) kw31 (rt30) = .ok callkw32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "Frame" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt35) = .ok a37 rt36) →
    (methodParts (g34) (rt36) = .ok none (rt36)) →
    (isFunction (g34) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [a37]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "frame" (call38) (rt39) = .ok () rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "frame" (rt40) = .ok a42 rt41) →
    (∀ ctx, om.getMethod ctx (a42) "pack" (rt41) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) []) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "num" (arg4) (rt47) = .ok () rt48) →
    (∀ ctx, om.setAttr ctx (arg0) "cancel" (arg5) (rt48) = .ok () rt49) →
    (∀ ctx, om.setAttr ctx (arg0) "default" (arg4) (rt49) = .ok () rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.getMethod ctx (a52) "bind" (rt51) = .ok (m54, self55) rt53) →
    (∀ ctx, om.getAttr ctx (arg0) "return_event" (rt53) = .ok a57 rt56) →
    (methodParts (m54) (rt56) = .ok none (rt56)) →
    (isFunction (m54) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) [.str "<Return>", a57]) [] (rt56) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt59 → loadGlobal e "range" r = .ok g60 { r with rt := rt61 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt61 → loadGlobal e "len" r = .ok g62 { r with rt := rt63 }) →
    (methodParts (g62) (rt63) = .ok none (rt63)) →
    (isFunction (g62) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (g62) (withSelf (.null) [arg3]) [] (rt63) = .ok call64 rt65) →
    (rt65.pendingExc = .null) →
    (methodParts (g60) (rt65) = .ok none (rt65)) →
    (isFunction (g60) (rt65) = .ok false (rt65)) →
    (∀ ctx, om.call ctx (g60) (withSelf (.null) [call64]) [] (rt65) = .ok call66 rt67) →
    (rt67.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call66) : RM (List Val)) (rt67) = .ok [it68, idx69] rt70) →
    (∀ e, (virtualNext e (it68) (idx69) : RM (Option (Val × Val))) (rt70) = .ok none rt71) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt71) = .ok a73 rt72) →
    (∀ ctx, om.getMethod ctx (a73) "protocol" (rt72) = .ok (m75, self76) rt74) →
    (∀ ctx, om.getAttr ctx (arg0) "wm_delete_window" (rt74) = .ok a78 rt77) →
    (methodParts (m75) (rt77) = .ok none (rt77)) →
    (isFunction (m75) (rt77) = .ok false (rt77)) →
    (∀ ctx, om.call ctx (m75) (withSelf (self76) [.str "WM_DELETE_WINDOW", a78]) [] (rt77) = .ok call79 rt80) →
    (rt80.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt80) = .ok a82 rt81) →
    (∀ ctx, om.getMethod ctx (a82) "transient" (rt81) = .ok (m84, self85) rt83) →
    (methodParts (m84) (rt83) = .ok none (rt83)) →
    (isFunction (m84) (rt83) = .ok false (rt83)) →
    (∀ ctx, om.call ctx (m84) (withSelf (self85) [arg1]) [] (rt83) = .ok call86 rt87) →
    (rt87.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt87 → loadGlobal e "_place_window" r = .ok g88 { r with rt := rt89 }) →
    (∀ ctx, om.getAttr ctx (arg0) "root" (rt89) = .ok a91 rt90) →
    (methodParts (g88) (rt90) = .ok none (rt90)) →
    (isFunction (g88) (rt90) = .ok false (rt90)) →
    (∀ ctx, om.call ctx (g88) (withSelf (.null) [a91, arg1]) [] (rt90) = .ok call92 rt93) →
    (rt93.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 90) f none rt = .ok (.none) { rt93 with pyRecursionRemaining := (rt93).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___wp : w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___spec := by
  unfold w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_code (k_2 : Val) (k_3 : Val) (k_5 : Val) : Code :=
{
  name := "buttonbox"
  qualname := "Dialog.buttonbox"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "add standard button box.\n\noverride if you do not want the standard buttons\n", .str "OK", k_2, k_3, .str "Cancel", k_5, .str "<Return>", .str "<Escape>"]
  names := #["Frame", "Button", "ok", "ACTIVE", "pack", "LEFT", "cancel", "bind"]
  localsplusnames := #["self", "box", "w"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 k_5 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_code k_2 k_3 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Frame" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt10 rt13 rt14 rt18 rt21 rt23 rt24 rt28 rt29 rt33 rt36 rt37 rt40 rt43 rt44 rt47 rt50 rt51 rt55 : Rt) (k_2 k_3 k_5 g1 arg0 call3 g5 a8 g9 callkw12 m15 self16 g17 callkw20 g22 a25 callkw27 m30 self31 g32 callkw35 m38 self39 a41 call42 m45 self46 a48 call49 m52 self53 call54 : Val) (kw11 kw19 kw26 kw34 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_code k_2 k_3 k_5) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Frame" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "Button" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "ok" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "ACTIVE" r = .ok g9 { r with rt := rt10 }) →
    (kwNames (k_2) (rt10) = .ok kw11 (rt10)) →
    (methodParts (g5) (rt10) = .ok none (rt10)) →
    (isFunction (g5) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [call3, .str "OK", Val.int 10, a8, g9]) kw11 (rt10) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw12) "pack" (rt13) = .ok (m15, self16) rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "LEFT" r = .ok g17 { r with rt := rt18 }) →
    (kwNames (k_3) (rt18) = .ok kw19 (rt18)) →
    (methodParts (m15) (rt18) = .ok none (rt18)) →
    (isFunction (m15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [g17, Val.int 5, Val.int 5]) kw19 (rt18) = .ok callkw20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "Button" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cancel" (rt23) = .ok a25 rt24) →
    (kwNames (k_5) (rt24) = .ok kw26 (rt24)) →
    (methodParts (g22) (rt24) = .ok none (rt24)) →
    (isFunction (g22) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [call3, .str "Cancel", Val.int 10, a25]) kw26 (rt24) = .ok callkw27 rt28) →
    (rt28.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw27) "pack" (rt28) = .ok (m30, self31) rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "LEFT" r = .ok g32 { r with rt := rt33 }) →
    (kwNames (k_3) (rt33) = .ok kw34 (rt33)) →
    (methodParts (m30) (rt33) = .ok none (rt33)) →
    (isFunction (m30) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [g32, Val.int 5, Val.int 5]) kw34 (rt33) = .ok callkw35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "bind" (rt36) = .ok (m38, self39) rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "ok" (rt37) = .ok a41 rt40) →
    (methodParts (m38) (rt40) = .ok none (rt40)) →
    (isFunction (m38) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [.str "<Return>", a41]) [] (rt40) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "bind" (rt43) = .ok (m45, self46) rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "cancel" (rt44) = .ok a48 rt47) →
    (methodParts (m45) (rt47) = .ok none (rt47)) →
    (isFunction (m45) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) [.str "<Escape>", a48]) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call3) "pack" (rt50) = .ok (m52, self53) rt51) →
    (methodParts (m52) (rt51) = .ok none (rt51)) →
    (isFunction (m52) (rt51) = .ok false (rt51)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) []) [] (rt51) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 61) f none rt = .ok (.none) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_wp : w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_spec := by
  unfold w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_code (k_0 : Val) (k_1 : Val) (k_3 : Val) : Code :=
{
  name := "body"
  qualname := "_QueryDialog.body"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[k_0, k_1, .str "entry", k_3]
  names := #["Label", "prompt", "LEFT", "grid", "W", "Entry", "entry", "E", "initialvalue", "insert", "select_range", "END"]
  localsplusnames := #["self", "master", "w"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 5 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 71 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 k_1 k_3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_code k_0 k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Label" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt10 rt14 rt17 rt19 rt22 rt23 rt24 rt26 rt30 rt32 rt34 rt37 rt38 rt40 : Rt) (k_0 k_1 k_3 g1 arg1 arg0 a4 g5 callkw8 m11 self12 g13 callkw16 g18 callkw21 a25 m27 self28 g29 g31 res33 callkw36 a39 a41 : Val) (kw7 kw15 kw20 kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_code k_0 k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Label" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "prompt" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "LEFT" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_0) (rt6) = .ok kw7 (rt6)) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a4, g5]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw8) "grid" (rt9) = .ok (m11, self12) rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "W" r = .ok g13 { r with rt := rt14 }) →
    (kwNames (k_1) (rt14) = .ok kw15 (rt14)) →
    (methodParts (m11) (rt14) = .ok none (rt14)) →
    (isFunction (m11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [Val.int 0, Val.int 5, g13]) kw15 (rt14) = .ok callkw16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "Entry" r = .ok g18 { r with rt := rt19 }) →
    (kwNames (k_3) (rt19) = .ok kw20 (rt19)) →
    (methodParts (g18) (rt19) = .ok none (rt19)) →
    (isFunction (g18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [arg1, .str "entry"]) kw20 (rt19) = .ok callkw21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "entry" (callkw21) (rt22) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "entry" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "grid" (rt24) = .ok (m27, self28) rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "W" r = .ok g29 { r with rt := rt30 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "E" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.binaryOp ctx 0 (g29) (g31) (rt32) = .ok res33 rt34) →
    (kwNames (k_1) (rt34) = .ok kw35 (rt34)) →
    (methodParts (m27) (rt34) = .ok none (rt34)) →
    (isFunction (m27) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [Val.int 1, Val.int 5, res33]) kw35 (rt34) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "initialvalue" (rt37) = .ok a39 rt38) →
    (a39 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "entry" (rt38) = .ok a41 rt40) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (a41) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt10 rt14 rt17 rt19 rt22 rt23 rt24 rt26 rt30 rt32 rt34 rt37 rt38 rt40 rt42 rt45 rt48 rt49 rt51 rt55 rt57 rt58 : Rt) (k_0 k_1 k_3 g1 arg1 arg0 a4 g5 callkw8 m11 self12 g13 callkw16 g18 callkw21 a25 m27 self28 g29 g31 res33 callkw36 a39 a41 m43 self44 a46 call47 a50 m52 self53 g54 call56 a59 : Val) (kw7 kw15 kw20 kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_code k_0 k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Label" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "prompt" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "LEFT" r = .ok g5 { r with rt := rt6 }) →
    (kwNames (k_0) (rt6) = .ok kw7 (rt6)) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a4, g5]) kw7 (rt6) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw8) "grid" (rt9) = .ok (m11, self12) rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "W" r = .ok g13 { r with rt := rt14 }) →
    (kwNames (k_1) (rt14) = .ok kw15 (rt14)) →
    (methodParts (m11) (rt14) = .ok none (rt14)) →
    (isFunction (m11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [Val.int 0, Val.int 5, g13]) kw15 (rt14) = .ok callkw16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "Entry" r = .ok g18 { r with rt := rt19 }) →
    (kwNames (k_3) (rt19) = .ok kw20 (rt19)) →
    (methodParts (g18) (rt19) = .ok none (rt19)) →
    (isFunction (g18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [arg1, .str "entry"]) kw20 (rt19) = .ok callkw21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "entry" (callkw21) (rt22) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "entry" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.getMethod ctx (a25) "grid" (rt24) = .ok (m27, self28) rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "W" r = .ok g29 { r with rt := rt30 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "E" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.binaryOp ctx 0 (g29) (g31) (rt32) = .ok res33 rt34) →
    (kwNames (k_1) (rt34) = .ok kw35 (rt34)) →
    (methodParts (m27) (rt34) = .ok none (rt34)) →
    (isFunction (m27) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [Val.int 1, Val.int 5, res33]) kw35 (rt34) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "initialvalue" (rt37) = .ok a39 rt38) →
    (a39 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "entry" (rt38) = .ok a41 rt40) →
    (∀ ctx, om.getMethod ctx (a41) "insert" (rt40) = .ok (m43, self44) rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "initialvalue" (rt42) = .ok a46 rt45) →
    (methodParts (m43) (rt45) = .ok none (rt45)) →
    (isFunction (m43) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (m43) (withSelf (self44) [Val.int 0, a46]) [] (rt45) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "entry" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.getMethod ctx (a50) "select_range" (rt49) = .ok (m52, self53) rt51) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt51 → loadGlobal e "END" r = .ok g54 { r with rt := rt55 }) →
    (methodParts (m52) (rt55) = .ok none (rt55)) →
    (isFunction (m52) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m52) (withSelf (self53) [Val.int 0, g54]) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "entry" (rt57) = .ok a59 rt58) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (a59) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_wp : w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_spec := by
  unfold w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_code (k_2 : Val) : Code :=
{
  name := "validate"
  qualname := "_QueryDialog.validate"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Illegal value", .str "\nPlease try again", k_2, .str "Too small", .str "The allowed minimum value is %s. Please try again.", .str "Too large", .str "The allowed maximum value is %s. Please try again."]
  names := #["getresult", "ValueError", "messagebox", "showwarning", "errormessage", "minvalue", "maxvalue", "result"]
  localsplusnames := #["self", "result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 16, 66, 47, 0, 194, 47, 53, 67, 40, 3, 195, 39, 1, 67, 40, 3]
}

def w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt12 rt15 rt18 : Rt) (k_2 arg0 ev1 g3 g8 a11 a13 res14 callkw17 : Val) (kw16 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getresult" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "messagebox" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "showwarning" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "errormessage" (rt10) = .ok a13 rt12) →
    (∀ ctx, om.binaryOp ctx 0 (a13) (.str "\nPlease try again") (rt12) = .ok res14 rt15) →
    (kwNames (k_2) (rt15) = .ok kw16 (rt15)) →
    (methodParts (a11) (rt15) = .ok none (rt15)) →
    (isFunction (a11) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [.str "Illegal value", res14, arg0]) kw16 (rt15) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (Val.int 0) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt18) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt18)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_2 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getresult" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt10 : Rt) (k_2 arg0 m2 self3 call4 a7 a9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getresult" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "minvalue" (rt5) = .ok a7 rt6) →
    (a7 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "maxvalue" (rt6) = .ok a9 rt8) →
    (a9 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call4) (rt8) = .ok () rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (Val.int 1) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_wp : w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_spec := by
  unfold w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_simpledialog_py__QueryString_body_code (k_1 : Val) : Code :=
{
  name := "body"
  qualname := "_QueryString.body"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, k_1]
  names := #["_QueryDialog", "body", "_QueryString__show", "configure"]
  localsplusnames := #["self", "master", "entry"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_simpledialog_py__QueryString_body_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryString_body_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_QueryDialog" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 : Rt) (k_1 g1 m4 self5 arg0 arg1 call6 a9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryString_body_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_QueryDialog" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "body" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_QueryString__show" (rt7) = .ok a9 rt8) →
    (a9 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (call6) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt10 rt13 rt17 : Rt) (k_1 g1 m4 self5 arg0 arg1 call6 a9 m11 self12 a14 callkw16 : Val) (kw15 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_simpledialog_py__QueryString_body_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_QueryDialog" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "body" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_QueryString__show" (rt7) = .ok a9 rt8) →
    (a9 ≠ .none) →
    (∀ ctx, om.getMethod ctx (call6) "configure" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "_QueryString__show" (rt10) = .ok a14 rt13) →
    (kwNames (k_1) (rt13) = .ok kw15 (rt13)) →
    (methodParts (m11) (rt13) = .ok none (rt13)) →
    (isFunction (m11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [a14]) kw15 (rt13) = .ok callkw16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call6) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_simpledialog_py__QueryString_body_wp : w17bl_Lib_tkinter_simpledialog_py__QueryString_body_spec := by
  unfold w17bl_Lib_tkinter_simpledialog_py__QueryString_body_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py__format_optdict_code : Code :=
{
  name := "_format_optdict"
  qualname := "_format_optdict"
  flags := 67108867
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Formats optdict to a tuple to pass it to tk.call.\n\nE.g. (script=False):\n  {'foreground': 'blue', 'padding': [1, 2, 3, 4]} returns:\n  ('-foreground', 'blue', '-padding', '1 2 3 4')", .str "-%s"]
  names := #["items", "append", "_format_optvalue", "_flatten"]
  localsplusnames := #["optdict", "script", "ignore", "opts", "opt", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 77 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 66 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 81 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 79 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py__format_optdict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_optdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt11 rt13 : Rt) (arg0 m2 self3 call4 it6 idx7 g10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_optdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_flatten" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt14 rt16 rt18 rt19 rt21 rt23 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 u12 u13 arg2 g20 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_optdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt14) = .ok true rt16) →
    (∀ ctx, om.contains ctx (arg2) (u12) (rt16) = .ok true rt18) →
    ((rt18).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt18) = .ok none rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "_flatten" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt14 rt16 rt17 rt21 rt23 rt24 rt26 rt28 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 u12 u13 arg2 m18 self19 res20 call22 g25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_optdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt14) = .ok false rt16) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt16) = .ok (m18, self19) rt17) →
    (∀ ctx, om.binaryOp ctx 6 (.str "-%s") (u12) (rt17) = .ok res20 rt21) →
    (methodParts (m18) (rt21) = .ok none (rt21)) →
    (isFunction (m18) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [res20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (u13 = .none) →
    ((rt23).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt23) = .ok none rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_flatten" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt14 rt16 rt17 rt21 rt23 rt24 rt28 rt30 rt32 rt33 rt35 rt37 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 u12 u13 arg2 m18 self19 res20 call22 m25 self26 g27 arg1 call29 call31 g34 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_optdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt14) = .ok false rt16) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt16) = .ok (m18, self19) rt17) →
    (∀ ctx, om.binaryOp ctx 6 (.str "-%s") (u12) (rt17) = .ok res20 rt21) →
    (methodParts (m18) (rt21) = .ok none (rt21)) →
    (isFunction (m18) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [res20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (u13 ≠ .none) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt23) = .ok (m25, self26) rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_format_optvalue" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g27) (rt28) = .ok none (rt28)) →
    (isFunction (g27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [u13, arg1]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m25) (rt30) = .ok none (rt30)) →
    (isFunction (m25) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ((rt32).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "_flatten" r = .ok g34 { r with rt := rt35 }) →
    (methodParts (g34) (rt35) = .ok none (rt35)) →
    (isFunction (g34) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g34) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (call36) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt14 rt16 rt18 rt19 rt23 rt25 rt26 rt28 rt30 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 u12 u13 arg2 m20 self21 res22 call24 g27 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_optdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt14) = .ok true rt16) →
    (∀ ctx, om.contains ctx (arg2) (u12) (rt16) = .ok false rt18) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.binaryOp ctx 6 (.str "-%s") (u12) (rt19) = .ok res22 rt23) →
    (methodParts (m20) (rt23) = .ok none (rt23)) →
    (isFunction (m20) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (u13 = .none) →
    ((rt25).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_flatten" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g27) (rt28) = .ok none (rt28)) →
    (isFunction (g27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call29) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt14 rt16 rt18 rt19 rt23 rt25 rt26 rt30 rt32 rt34 rt35 rt37 rt39 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 u12 u13 arg2 m20 self21 res22 call24 m27 self28 g29 arg1 call31 call33 g36 call38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_optdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (4 < f.fast.size) →
    (5 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg2) (rt14) = .ok true rt16) →
    (∀ ctx, om.contains ctx (arg2) (u12) (rt16) = .ok false rt18) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt18) = .ok (m20, self21) rt19) →
    (∀ ctx, om.binaryOp ctx 6 (.str "-%s") (u12) (rt19) = .ok res22 rt23) →
    (methodParts (m20) (rt23) = .ok none (rt23)) →
    (isFunction (m20) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (u13 ≠ .none) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "append" (rt25) = .ok (m27, self28) rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_format_optvalue" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g29) (rt30) = .ok none (rt30)) →
    (isFunction (g29) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [u13, arg1]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (methodParts (m27) (rt32) = .ok none (rt32)) →
    (isFunction (m27) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [call31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ((rt34).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt34) = .ok none rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "_flatten" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (call38) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py__format_optdict_wp : w17bl_Lib_tkinter_ttk_py__format_optdict_spec := by
  unfold w17bl_Lib_tkinter_ttk_py__format_optdict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py__mapdict_values_code : Code :=
{
  name := "_mapdict_values"
  qualname := "_mapdict_values"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1), .str " "]
  names := #["len", "join", "append"]
  localsplusnames := #["items", "opt_val", "state", "val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 98 }, { op := .CACHE, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .UNPACK_EX, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 17 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 100 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py__mapdict_values_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__mapdict_values_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (arg0 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__mapdict_values_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py__mapdict_values_wp : w17bl_Lib_tkinter_ttk_py__mapdict_values_spec := by
  unfold w17bl_Lib_tkinter_ttk_py__mapdict_values_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py__format_mapdict_code : Code :=
{
  name := "_format_mapdict"
  qualname := "_format_mapdict"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "Formats mapdict to pass it to tk.call.\n\nE.g. (script=False):\n  {'expand': [('active', 'selected', 'grey'), ('focus', [1, 2, 3, 4])]}\n\n  returns:\n\n  ('-expand', '{active selected} grey focus {1, 2, 3, 4}')", .str "-%s"]
  names := #["items", "extend", "_format_optvalue", "_mapdict_values", "_flatten"]
  localsplusnames := #["mapdict", "script", "opts", "opt", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py__format_mapdict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_mapdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt9 rt11 rt13 : Rt) (arg0 m2 self3 call4 it6 idx7 g10 call12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_mapdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_flatten" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt8 rt11 rt14 rt15 rt19 rt21 rt23 rt25 rt27 rt29 rt30 rt32 rt34 : Rt) (arg0 m2 self3 call4 it6 idx7 item9 idx10 u12 u13 m16 self17 res18 g20 g22 call24 arg1 call26 call28 g31 call33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__format_mapdict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "items" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call4) : RM (List Val)) (rt5) = .ok [it6, idx7] rt8) →
    (∀ e, (virtualNext e (it6) (idx7) : RM (Option (Val × Val))) (rt8) = .ok (some (item9, idx10)) rt11) →
    (∀ ctx, (unpackIterable om ctx (item9) 2 none : RM (List Val)) (rt11) = .ok [u12, u13] rt14) →
    (3 < f.fast.size) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) "extend" (rt14) = .ok (m16, self17) rt15) →
    (∀ ctx, om.binaryOp ctx 6 (.str "-%s") (u12) (rt15) = .ok res18 rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "_format_optvalue" r = .ok g20 { r with rt := rt21 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "_mapdict_values" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [u13]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (methodParts (g20) (rt25) = .ok none (rt25)) →
    (isFunction (g20) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call24, arg1]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m16) ({ rt27 with heap := (rt27).heap.push (.tuple ([res18, call26] : List Val).toArray) }) = .ok none ({ rt27 with heap := (rt27).heap.push (.tuple ([res18, call26] : List Val).toArray) })) →
    (isFunction (m16) ({ rt27 with heap := (rt27).heap.push (.tuple ([res18, call26] : List Val).toArray) }) = .ok false ({ rt27 with heap := (rt27).heap.push (.tuple ([res18, call26] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [.ref (rt27).heap.size]) [] ({ rt27 with heap := (rt27).heap.push (.tuple ([res18, call26] : List Val).toArray) }) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    ((rt29).pendingExc = .null) →
    (∀ e, (virtualNext e (it6) (idx10) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "_flatten" r = .ok g31 { r with rt := rt32 }) →
    (methodParts (g31) (rt32) = .ok none (rt32)) →
    (isFunction (g31) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py__format_mapdict_wp : w17bl_Lib_tkinter_ttk_py__format_mapdict_spec := by
  unfold w17bl_Lib_tkinter_ttk_py__format_mapdict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py__val_or_dict_code (k_1 : Val) : Code :=
{
  name := "_val_or_dict"
  qualname := "_val_or_dict"
  flags := 67108871
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Format options then call Tk command with args and options and return\nthe appropriate result.\n\nIf no option is specified, a dict is returned. If an option is\nspecified with the None value, the value for that option is returned.\nOtherwise, the function just sets the passed options and the caller\nshouldn't be expecting a return value anyway.", k_1]
  names := #["_format_optdict", "call", "len", "_splitdict", "_tclobj_to_py"]
  localsplusnames := #["tk", "options", "args", "res"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py__val_or_dict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__val_or_dict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_format_optdict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (k_1 g1 arg1 call3 arg0 a6 arg2 res7 callex9 g11 call13 res15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__val_or_dict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_format_optdict" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "call" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 0 (arg2) (call3) (rt5) = .ok res7 rt8) →
    ((isExactTuple (res7) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (a6) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (a6) (res7) (.null) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "len" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [call3]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (call13) (Val.int 2) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.isTrue ctx (res15) (rt16) = .ok true rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (callex9) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt25 : Rt) (k_1 g1 arg1 call3 arg0 a6 arg2 res7 callex9 g11 call13 res15 g19 g21 callkw24 : Val) (kw23 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__val_or_dict_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_format_optdict" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "call" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 0 (arg2) (call3) (rt5) = .ok res7 rt8) →
    ((isExactTuple (res7) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (a6) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (a6) (res7) (.null) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "len" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [call3]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (call13) (Val.int 2) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.isTrue ctx (res15) (rt16) = .ok false rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "_splitdict" r = .ok g19 { r with rt := rt20 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_tclobj_to_py" r = .ok g21 { r with rt := rt22 }) →
    (kwNames (k_1) (rt22) = .ok kw23 (rt22)) →
    (methodParts (g19) (rt22) = .ok none (rt22)) →
    (isFunction (g19) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg0, callex9, g21]) kw23 (rt22) = .ok callkw24 rt25) →
    (rt25.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (callkw24) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py__val_or_dict_wp : w17bl_Lib_tkinter_ttk_py__val_or_dict_spec := by
  unfold w17bl_Lib_tkinter_ttk_py__val_or_dict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code : Code :=
{
  name := "_tclobj_to_py"
  qualname := "_tclobj_to_py"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return value converted from Tcl object to Python object.", .str "__len__", .str "typename", .str "StateSpec"]
  names := #["hasattr", "isinstance", "str", "getattr", "_list_from_statespec", "list", "map", "_convert_stringval", "tuple", "len"]
  localsplusnames := #["val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 104 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 86 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .JUMP_FORWARD, arg := 55 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .JUMP_FORWARD, arg := 29 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py__tclobj_to_py_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (arg0 g3 call5 g9 call11 g13 g15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "hasattr" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .str "typename"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_convert_stringval" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "isinstance" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "tuple" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call11, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call11) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (arg0 g3 call5 g9 g11 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "hasattr" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .str "typename"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "tuple" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (arg0) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 : Rt) (arg0 g3 call5 g9 call11 g15 call17 g19 g21 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "hasattr" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .str "__len__"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "hasattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .str "typename"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_convert_stringval" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "isinstance" r = .ok g19 { r with rt := rt20 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "tuple" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g19) (rt22) = .ok none (rt22)) →
    (isFunction (g19) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [call17, g21]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok false rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (call17) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (arg0 g3 call5 g9 call11 g15 g17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "hasattr" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .str "__len__"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "hasattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .str "typename"]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "tuple" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (arg0) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 : Rt) (arg0 g3 call5 g9 g11 call13 g17 call19 g23 call25 g27 g29 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "hasattr" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .str "__len__"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "str" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "hasattr" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg0, .str "typename"]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "_convert_stringval" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g23) (rt24) = .ok none (rt24)) →
    (isFunction (g23) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg0]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "isinstance" r = .ok g27 { r with rt := rt28 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "tuple" r = .ok g29 { r with rt := rt30 }) →
    (methodParts (g27) (rt30) = .ok none (rt30)) →
    (isFunction (g27) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [call25, g29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call31) (rt32) = .ok false rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (call25) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 : Rt) (arg0 g3 call5 g9 g11 call13 g17 call19 g23 g25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py__tclobj_to_py_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "hasattr" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .str "__len__"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "str" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "hasattr" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg0, .str "typename"]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "tuple" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g23) (rt26) = .ok none (rt26)) →
    (isFunction (g23) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg0, g25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok false rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (arg0) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py__tclobj_to_py_wp : w17bl_Lib_tkinter_ttk_py__tclobj_to_py_spec := by
  unfold w17bl_Lib_tkinter_ttk_py__tclobj_to_py_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Style_configure_code : Code :=
{
  name := "configure"
  qualname := "Style.configure"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Query or sets the default value of the specified option(s) in\nstyle.\n\nEach key in kw is an option and each value is either a string or\na sequence identifying the value for that option.", .str "configure"]
  names := #["_val_or_dict", "tk", "_name"]
  localsplusnames := #["self", "style", "query_opt", "kw", "result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Style_configure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_name" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "configure", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call7) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 rt11 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_name" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "configure", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok true rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (call8) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt12 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_name" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "configure", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok true rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call7) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt10 rt12 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_name" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "configure", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok false rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 rt11 rt13 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_name" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "configure", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    (∀ ctx, om.isTrue ctx (arg2) (rt11) = .ok true rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call8) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 rt11 rt13 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Style_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_name" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "configure", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call8) (rt9) = .ok false rt11) →
    (∀ ctx, om.isTrue ctx (arg2) (rt11) = .ok false rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Style_configure_wp : w17bl_Lib_tkinter_ttk_py_Style_configure_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Style_configure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Notebook_tab_code : Code :=
{
  name := "tab"
  qualname := "Notebook.tab"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Query or modify the options of the specific tab_id.\n\nIf kw is not given, returns a dict of the tab option values. If option\nis specified, returns the value of that option. Otherwise, sets the\noptions to the corresponding values.", .str "tab"]
  names := #["_val_or_dict", "tk", "_w"]
  localsplusnames := #["self", "tab_id", "option", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Notebook_tab_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Notebook_tab_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Notebook_tab_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "tab", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Notebook_tab_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Notebook_tab_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "tab", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Notebook_tab_wp : w17bl_Lib_tkinter_ttk_py_Notebook_tab_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Notebook_tab_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Notebook_tabs_code (k_2 : Val) : Code :=
{
  name := "tabs"
  qualname := "Notebook.tabs"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Returns a list of windows managed by the notebook.", .str "tabs", k_2]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Notebook_tabs_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Notebook_tabs_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 : Rt) (k_2 arg0 a2 m4 self5 a7 m9 self10 a12 call13 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Notebook_tabs_code k_2) →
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
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "tabs"]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (methodParts (m4) (rt16) = .ok none (rt16)) →
    (isFunction (m4) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call13]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 : Rt) (k_2 arg0 a2 m4 self5 a7 m9 self10 a12 call13 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Notebook_tabs_code k_2) →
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
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "tabs"]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (methodParts (m4) (rt16) = .ok none (rt16)) →
    (isFunction (m4) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [k_2]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Notebook_tabs_wp : w17bl_Lib_tkinter_ttk_py_Notebook_tabs_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Notebook_tabs_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_code : Code :=
{
  name := "pane"
  qualname := "Panedwindow.pane"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Query or modify the options of the specified pane.\n\npane is either an integer index or the name of a managed subwindow.\nIf kw is not given, returns a dict of the pane option values. If\noption is specified then the value for that option is returned.\nOtherwise, sets the options to the corresponding values.", .str "pane"]
  names := #["_val_or_dict", "tk", "_w"]
  localsplusnames := #["self", "pane", "option", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "pane", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "pane", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_wp : w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Treeview_get_children_code (k_2 : Val) : Code :=
{
  name := "get_children"
  qualname := "Treeview.get_children"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Returns a tuple of children belonging to item.\n\nIf item is not specified, returns root children.", .str "children", k_2]
  names := #["tk", "splitlist", "call", "_w"]
  localsplusnames := #["self", "item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST, arg := 1 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Treeview_get_children_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_get_children_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 rt20 : Rt) (k_2 arg0 a2 m4 self5 a7 m9 self10 a12 arg1 call15 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_get_children_code k_2) →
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
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok true rt14) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "children", arg1]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    (methodParts (m4) (rt18) = .ok none (rt18)) →
    (isFunction (m4) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call15]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 rt20 : Rt) (k_2 arg0 a2 m4 self5 a7 m9 self10 a12 arg1 call15 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_get_children_code k_2) →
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
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok true rt14) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "children", arg1]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    (methodParts (m4) (rt18) = .ok none (rt18)) →
    (isFunction (m4) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [k_2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 rt20 : Rt) (k_2 arg0 a2 m4 self5 a7 m9 self10 a12 arg1 call15 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_get_children_code k_2) →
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
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok false rt14) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "children", .str ""]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    (methodParts (m4) (rt18) = .ok none (rt18)) →
    (isFunction (m4) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call15]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt11 rt14 rt16 rt18 rt20 : Rt) (k_2 arg0 a2 m4 self5 a7 m9 self10 a12 arg1 call15 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_get_children_code k_2) →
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
    (∀ ctx, om.isTrue ctx (arg1) (rt11) = .ok false rt14) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, .str "children", .str ""]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    (methodParts (m4) (rt18) = .ok none (rt18)) →
    (isFunction (m4) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [k_2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Treeview_get_children_wp : w17bl_Lib_tkinter_ttk_py_Treeview_get_children_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Treeview_get_children_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Treeview_column_code : Code :=
{
  name := "column"
  qualname := "Treeview.column"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Query or modify the options for the specified column.\n\nIf kw is not given, returns a dict of the column option values. If\noption is specified then the value for that option is returned.\nOtherwise, sets the options to the corresponding values.", .str "column"]
  names := #["_val_or_dict", "tk", "_w"]
  localsplusnames := #["self", "column", "option", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Treeview_column_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_column_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_column_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "column", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_column_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_column_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "column", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Treeview_column_wp : w17bl_Lib_tkinter_ttk_py_Treeview_column_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Treeview_column_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Treeview_heading_code : Code :=
{
  name := "heading"
  qualname := "Treeview.heading"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Query or modify the heading options for the specified column.\n\nIf kw is not given, returns a dict of the heading option values. If\noption is specified then the value for that option is returned.\nOtherwise, sets the options to the corresponding values.\n\nValid options/values are:\n    text: text\n        The text to display in the column heading\n    image: image_name\n        Specifies an image to display to the right of the column\n        heading\n    anchor: anchor\n        Specifies how the heading text should be aligned. One of\n        the standard Tk anchor values\n    command: callback\n        A callback to be invoked when the heading label is\n        pressed.\n\nTo configure the tree column heading, call this with column = \"#0\" ", .str "command", .str "heading"]
  names := #["get", "isinstance", "str", "master", "register", "_substitute", "_val_or_dict", "tk", "_w"]
  localsplusnames := #["self", "column", "option", "kw", "cmd"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 63 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Treeview_heading_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg3) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt12 rt15 : Rt) (arg3 m2 self3 call4 arg2 g8 arg0 a11 a13 arg1 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg3) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "command"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_val_or_dict" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt10) = .ok a13 rt12) →
    (methodParts (g8) (rt12) = .ok none (rt12)) →
    (isFunction (g8) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [a11, arg3, a13, .str "heading", arg1]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt11 rt13 rt16 : Rt) (arg3 m2 self3 call4 arg2 g9 arg0 a12 a14 arg1 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg3) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "command"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) (rt7) = .ok () rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_val_or_dict" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt11) = .ok a14 rt13) →
    (methodParts (g9) (rt13) = .ok none (rt13)) →
    (isFunction (g9) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [a12, arg3, a14, .str "heading", arg1]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt18 rt20 rt23 : Rt) (arg3 m2 self3 call4 g8 g10 call12 arg2 g16 arg0 a19 a21 arg1 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg3) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "command"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "isinstance" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "str" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g8) (rt11) = .ok none (rt11)) →
    (isFunction (g8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [call4, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_val_or_dict" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt18) = .ok a21 rt20) →
    (methodParts (g16) (rt20) = .ok none (rt20)) →
    (isFunction (g16) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [a19, arg3, a21, .str "heading", arg1]) [] (rt20) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt18 rt19 rt21 rt24 : Rt) (arg3 m2 self3 call4 g8 g10 call12 arg2 g17 arg0 a20 a22 arg1 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg3) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "command"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "isinstance" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "str" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g8) (rt11) = .ok none (rt11)) →
    (isFunction (g8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [call4, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok true rt15) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) (rt15) = .ok () rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "_val_or_dict" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt19) = .ok a22 rt21) →
    (methodParts (g17) (rt21) = .ok none (rt21)) →
    (isFunction (g17) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [a20, arg3, a22, .str "heading", arg1]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt18 rt21 rt24 rt25 rt27 rt28 rt30 rt33 : Rt) (arg3 m2 self3 call4 g8 g10 call12 arg0 a17 m19 self20 a22 call23 arg2 g26 a29 a31 arg1 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg3) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "command"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "isinstance" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "str" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g8) (rt11) = .ok none (rt11)) →
    (isFunction (g8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [call4, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "master" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "register" (rt16) = .ok (m19, self20) rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_substitute" (rt18) = .ok a22 rt21) →
    (methodParts (m19) (rt21) = .ok none (rt21)) →
    (isFunction (m19) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call4, a22]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.setItem ctx (arg3) (.str "command") (call23) (rt24) = .ok () rt25) →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "_val_or_dict" r = .ok g26 { r with rt := rt27 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt28) = .ok a31 rt30) →
    (methodParts (g26) (rt30) = .ok none (rt30)) →
    (isFunction (g26) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [a29, arg3, a31, .str "heading", arg1]) [] (rt30) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (call32) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 rt16 rt18 rt21 rt24 rt25 rt26 rt28 rt29 rt31 rt34 : Rt) (arg3 m2 self3 call4 g8 g10 call12 arg0 a17 m19 self20 a22 call23 arg2 g27 a30 a32 arg1 call33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (arg3) "get" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "command"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "isinstance" r = .ok g8 { r with rt := rt9 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "str" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g8) (rt11) = .ok none (rt11)) →
    (isFunction (g8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [call4, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "master" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "register" (rt16) = .ok (m19, self20) rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "_substitute" (rt18) = .ok a22 rt21) →
    (methodParts (m19) (rt21) = .ok none (rt21)) →
    (isFunction (m19) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call4, a22]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.setItem ctx (arg3) (.str "command") (call23) (rt24) = .ok () rt25) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) (rt25) = .ok () rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "_val_or_dict" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt29) = .ok a32 rt31) →
    (methodParts (g27) (rt31) = .ok none (rt31)) →
    (isFunction (g27) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [a30, arg3, a32, .str "heading", arg1]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Treeview_heading_wp : w17bl_Lib_tkinter_ttk_py_Treeview_heading_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Treeview_heading_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Treeview_item_code : Code :=
{
  name := "item"
  qualname := "Treeview.item"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Query or modify the options for the specified item.\n\nIf no options are given, a dict with options/values for the item\nis returned. If option is specified then the value for that option\nis returned. Otherwise, sets the options to the corresponding\nvalues as given by kw.", .str "item"]
  names := #["_val_or_dict", "tk", "_w"]
  localsplusnames := #["self", "item", "option", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Treeview_item_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_item_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_item_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "item", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_item_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_item_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "item", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Treeview_item_wp : w17bl_Lib_tkinter_ttk_py_Treeview_item_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Treeview_item_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Treeview_set_code (k_2 : Val) : Code :=
{
  name := "set"
  qualname := "Treeview.set"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Query or set the value of given item.\n\nWith one argument, return a dictionary of column/value pairs\nfor the specified item. With two arguments, return the current\nvalue of the specified column. With three arguments, set the\nvalue of given column in given item to the specified value.", .str "set", k_2]
  names := #["tk", "call", "_w", "_splitdict", "_tclobj_to_py"]
  localsplusnames := #["self", "item", "column", "value", "res"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Treeview_set_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_set_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tk" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (k_2 arg0 a2 m4 self5 a7 arg1 arg2 arg3 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_set_code k_2) →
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
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "set", arg1, arg2, arg3]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 rt11 rt12 rt15 rt18 : Rt) (k_2 arg0 a2 m4 self5 a7 arg1 arg2 arg3 call8 g10 a13 g14 callkw17 : Val) (kw16 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_set_code k_2) →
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
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "set", arg1, arg2, arg3]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 = .none) →
    (arg3 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "_splitdict" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt11) = .ok a13 rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_tclobj_to_py" r = .ok g14 { r with rt := rt15 }) →
    (kwNames (k_2) (rt15) = .ok kw16 (rt15)) →
    (methodParts (g10) (rt15) = .ok none (rt15)) →
    (isFunction (g10) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [a13, call8, .bool false, g14]) kw16 (rt15) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (callkw17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt9 : Rt) (k_2 arg0 a2 m4 self5 a7 arg1 arg2 arg3 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_set_code k_2) →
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
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7, .str "set", arg1, arg2, arg3]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (4 < f.fast.size) →
    (arg2 = .none) →
    (arg3 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Treeview_set_wp : w17bl_Lib_tkinter_ttk_py_Treeview_set_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Treeview_set_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_code : Code :=
{
  name := "tag_configure"
  qualname := "Treeview.tag_configure"
  flags := 201326603
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Query or modify the options for the specified tagname.\n\nIf kw is not given, returns a dict of the option settings for tagname.\nIf option is specified, returns the value for that option for the\nspecified tagname. Otherwise, sets the options to the corresponding\nvalues for the given tagname.", .str "tag", .str "configure"]
  names := #["_val_or_dict", "tk", "_w"]
  localsplusnames := #["self", "tagname", "option", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 50 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 10 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (arg2 g1 arg0 a4 arg3 a6 arg1 call7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_val_or_dict" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt3) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, arg3, a6, .str "tag", .str "configure", arg1]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt9 : Rt) (arg2 arg3 g2 arg0 a5 a7 arg1 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (arg2 ≠ .none) →
    (∀ ctx, om.setItem ctx (arg3) (arg2) (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "_val_or_dict" r = .ok g2 { r with rt := rt3 }) →
    (∀ ctx, om.getAttr ctx (arg0) "tk" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_w" (rt4) = .ok a7 rt6) →
    (methodParts (g2) (rt6) = .ok none (rt6)) →
    (isFunction (g2) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [a5, arg3, a7, .str "tag", .str "configure", arg1]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_wp : w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_spec := by
  unfold w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17bl-Lib-tkinter-colorchooser-py-Chooser--fixoptions"
    pyFile := "Lib/tkinter/colorchooser.py"
    pyFns := ["Chooser._fixoptions"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 4 paths, sha256=d4658994af420ce2)."
    source := "Lib/tkinter/colorchooser.py:Chooser._fixoptions"
    status := .proven
    prop := ``w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_spec
    thm := some ``w17bl_Lib_tkinter_colorchooser_py_Chooser__fixoptions_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-colorchooser-py-Chooser--fixresult"
    pyFile := "Lib/tkinter/colorchooser.py"
    pyFns := ["Chooser._fixresult"]
    statement := "Certified bytecode WP with E37 blind external spec (4/7 non-trivial mutants killed, 4 paths, sha256=d614ead4e449490b)."
    source := "Lib/tkinter/colorchooser.py:Chooser._fixresult"
    status := .proven
    prop := ``w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_spec
    thm := some ``w17bl_Lib_tkinter_colorchooser_py_Chooser__fixresult_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-commondialog-py-Dialog---init--"
    pyFile := "Lib/tkinter/commondialog.py"
    pyFns := ["Dialog.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 4 paths, sha256=75d6c7a6e2ce270a)."
    source := "Lib/tkinter/commondialog.py:Dialog.__init__"
    status := .proven
    prop := ``w17bl_Lib_tkinter_commondialog_py_Dialog___init___spec
    thm := some ``w17bl_Lib_tkinter_commondialog_py_Dialog___init___wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-dnd-py-Icon-attach"
    pyFile := "Lib/tkinter/dnd.py"
    pyFns := ["Icon.attach"]
    statement := "Certified bytecode WP with E37 blind external spec (6/12 non-trivial mutants killed, 6 paths, sha256=bfd20ce480b4e669)."
    source := "Lib/tkinter/dnd.py:Icon.attach"
    status := .proven
    prop := ``w17bl_Lib_tkinter_dnd_py_Icon_attach_spec
    thm := some ``w17bl_Lib_tkinter_dnd_py_Icon_attach_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-filedialog-py-SaveFileDialog-ok-command"
    pyFile := "Lib/tkinter/filedialog.py"
    pyFns := ["SaveFileDialog.ok_command"]
    statement := "Certified bytecode WP with E37 blind external spec (11/13 non-trivial mutants killed, 4 paths, sha256=36186118b203b82f)."
    source := "Lib/tkinter/filedialog.py:SaveFileDialog.ok_command"
    status := .proven
    prop := ``w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_spec
    thm := some ``w17bl_Lib_tkinter_filedialog_py_SaveFileDialog_ok_command_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-filedialog-py--Dialog--fixoptions"
    pyFile := "Lib/tkinter/filedialog.py"
    pyFns := ["_Dialog._fixoptions"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=31d107fadbe0a201)."
    source := "Lib/tkinter/filedialog.py:_Dialog._fixoptions"
    status := .proven
    prop := ``w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_spec
    thm := some ``w17bl_Lib_tkinter_filedialog_py__Dialog__fixoptions_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-font-py-Font--set"
    pyFile := "Lib/tkinter/font.py"
    pyFns := ["Font._set"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=523ff3dd8371d4f1)."
    source := "Lib/tkinter/font.py:Font._set"
    status := .proven
    prop := ``w17bl_Lib_tkinter_font_py_Font__set_spec
    thm := some ``w17bl_Lib_tkinter_font_py_Font__set_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-font-py-Font--get"
    pyFile := "Lib/tkinter/font.py"
    pyFns := ["Font._get"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=37be1846f2e8f3c7)."
    source := "Lib/tkinter/font.py:Font._get"
    status := .proven
    prop := ``w17bl_Lib_tkinter_font_py_Font__get_spec
    thm := some ``w17bl_Lib_tkinter_font_py_Font__get_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-font-py-Font--mkdict"
    pyFile := "Lib/tkinter/font.py"
    pyFns := ["Font._mkdict"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=4bcc2309ddcc173b)."
    source := "Lib/tkinter/font.py:Font._mkdict"
    status := .proven
    prop := ``w17bl_Lib_tkinter_font_py_Font__mkdict_spec
    thm := some ``w17bl_Lib_tkinter_font_py_Font__mkdict_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-font-py-Font---del--"
    pyFile := "Lib/tkinter/font.py"
    pyFns := ["Font.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=ff0b3811324290b1)."
    source := "Lib/tkinter/font.py:Font.__del__"
    status := .proven
    prop := ``w17bl_Lib_tkinter_font_py_Font___del___spec
    thm := some ``w17bl_Lib_tkinter_font_py_Font___del___wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-simpledialog-py-SimpleDialog---init--"
    pyFile := "Lib/tkinter/simpledialog.py"
    pyFns := ["SimpleDialog.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (10/11 non-trivial mutants killed, 5 paths, sha256=7a57db706ac5b1e6)."
    source := "Lib/tkinter/simpledialog.py:SimpleDialog.__init__"
    status := .proven
    prop := ``w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___spec
    thm := some ``w17bl_Lib_tkinter_simpledialog_py_SimpleDialog___init___wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-simpledialog-py-Dialog-buttonbox"
    pyFile := "Lib/tkinter/simpledialog.py"
    pyFns := ["Dialog.buttonbox"]
    statement := "Certified bytecode WP with E37 blind external spec (10/10 non-trivial mutants killed, 2 paths, sha256=8da49ccfc1803839)."
    source := "Lib/tkinter/simpledialog.py:Dialog.buttonbox"
    status := .proven
    prop := ``w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_spec
    thm := some ``w17bl_Lib_tkinter_simpledialog_py_Dialog_buttonbox_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-simpledialog-py--QueryDialog-body"
    pyFile := "Lib/tkinter/simpledialog.py"
    pyFns := ["_QueryDialog.body"]
    statement := "Certified bytecode WP with E37 blind external spec (6/10 non-trivial mutants killed, 3 paths, sha256=3cf1c0a540b6c180)."
    source := "Lib/tkinter/simpledialog.py:_QueryDialog.body"
    status := .proven
    prop := ``w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_spec
    thm := some ``w17bl_Lib_tkinter_simpledialog_py__QueryDialog_body_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-simpledialog-py--QueryDialog-validate"
    pyFile := "Lib/tkinter/simpledialog.py"
    pyFns := ["_QueryDialog.validate"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 3 paths, sha256=37f276fe9d7f8715)."
    source := "Lib/tkinter/simpledialog.py:_QueryDialog.validate"
    status := .proven
    prop := ``w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_spec
    thm := some ``w17bl_Lib_tkinter_simpledialog_py__QueryDialog_validate_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-simpledialog-py--QueryString-body"
    pyFile := "Lib/tkinter/simpledialog.py"
    pyFns := ["_QueryString.body"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=d70470abb393b432)."
    source := "Lib/tkinter/simpledialog.py:_QueryString.body"
    status := .proven
    prop := ``w17bl_Lib_tkinter_simpledialog_py__QueryString_body_spec
    thm := some ``w17bl_Lib_tkinter_simpledialog_py__QueryString_body_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py--format-optdict"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["_format_optdict"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 7 paths, sha256=eaabfb1e9dd94121)."
    source := "Lib/tkinter/ttk.py:_format_optdict"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py__format_optdict_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py__format_optdict_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py--mapdict-values"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["_mapdict_values"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 2 paths, sha256=fab1dd6b6e8e108c)."
    source := "Lib/tkinter/ttk.py:_mapdict_values"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py__mapdict_values_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py__mapdict_values_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py--format-mapdict"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["_format_mapdict"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=4be73ec1205d3dfa)."
    source := "Lib/tkinter/ttk.py:_format_mapdict"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py__format_mapdict_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py__format_mapdict_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py--val-or-dict"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["_val_or_dict"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=ee7e0a825c3bd5ef)."
    source := "Lib/tkinter/ttk.py:_val_or_dict"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py__val_or_dict_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py__val_or_dict_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py--tclobj-to-py"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["_tclobj_to_py"]
    statement := "Certified bytecode WP with E37 blind external spec (11/13 non-trivial mutants killed, 7 paths, sha256=ed4ae4af3535b8c9)."
    source := "Lib/tkinter/ttk.py:_tclobj_to_py"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py__tclobj_to_py_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py__tclobj_to_py_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Style-configure"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Style.configure"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 8 paths, sha256=673fa480b7d55e73)."
    source := "Lib/tkinter/ttk.py:Style.configure"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Style_configure_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Style_configure_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Notebook-tab"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Notebook.tab"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=647045fe8bffb402)."
    source := "Lib/tkinter/ttk.py:Notebook.tab"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Notebook_tab_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Notebook_tab_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Notebook-tabs"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Notebook.tabs"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=c017948bbe5ea222)."
    source := "Lib/tkinter/ttk.py:Notebook.tabs"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Notebook_tabs_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Notebook_tabs_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Panedwindow-pane"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Panedwindow.pane"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=647045fe8bffb402)."
    source := "Lib/tkinter/ttk.py:Panedwindow.pane"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Panedwindow_pane_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Treeview-get-children"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Treeview.get_children"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 5 paths, sha256=6928757ee96a469c)."
    source := "Lib/tkinter/ttk.py:Treeview.get_children"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Treeview_get_children_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Treeview_get_children_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Treeview-column"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Treeview.column"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=647045fe8bffb402)."
    source := "Lib/tkinter/ttk.py:Treeview.column"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Treeview_column_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Treeview_column_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Treeview-heading"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Treeview.heading"]
    statement := "Certified bytecode WP with E37 blind external spec (4/6 non-trivial mutants killed, 7 paths, sha256=9de922277015e8c0)."
    source := "Lib/tkinter/ttk.py:Treeview.heading"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Treeview_heading_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Treeview_heading_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Treeview-item"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Treeview.item"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=647045fe8bffb402)."
    source := "Lib/tkinter/ttk.py:Treeview.item"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Treeview_item_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Treeview_item_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Treeview-set"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Treeview.set"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 4 paths, sha256=9b41dd118767584e)."
    source := "Lib/tkinter/ttk.py:Treeview.set"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Treeview_set_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Treeview_set_wp },
  { id := "bytecode-wp-w17bl-Lib-tkinter-ttk-py-Treeview-tag-configure"
    pyFile := "Lib/tkinter/ttk.py"
    pyFns := ["Treeview.tag_configure"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=7a956850b6d88c8e)."
    source := "Lib/tkinter/ttk.py:Treeview.tag_configure"
    status := .proven
    prop := ``w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_spec
    thm := some ``w17bl_Lib_tkinter_ttk_py_Treeview_tag_configure_wp }
]

end PyLean.Bytecode.Wave17bl
