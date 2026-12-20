import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17bm): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17bm

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17bm_Lib_turtle_py_Vec2D___rmul___code : Code :=
{
  name := "__rmul__"
  qualname := "Vec2D.__rmul__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (0)]
  names := #["isinstance", "int", "float", "Vec2D", "NotImplemented"]
  localsplusnames := #["self", "other"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_Vec2D___rmul___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Vec2D___rmul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg1 g3 call5 g9 arg0 res11 res13 res15 res17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Vec2D___rmul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Vec2D" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (Val.int 0) (rt10) = .ok res11 rt12) →
    (∀ ctx, om.binaryOp ctx 5 (res11) (arg1) (rt12) = .ok res13 rt14) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (Val.int 1) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.binaryOp ctx 5 (res15) (arg1) (rt16) = .ok res17 rt18) →
    (methodParts (g9) (rt18) = .ok none (rt18)) →
    (isFunction (g9) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [res13, res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 : Rt) (g1 arg1 g3 call5 g9 g11 call13 g17 arg0 res19 res21 res23 res25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Vec2D___rmul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "float" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "Vec2D" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (Val.int 0) (rt18) = .ok res19 rt20) →
    (∀ ctx, om.binaryOp ctx 5 (res19) (arg1) (rt20) = .ok res21 rt22) →
    (∀ ctx, om.binaryOp ctx 26 (arg0) (Val.int 1) (rt22) = .ok res23 rt24) →
    (∀ ctx, om.binaryOp ctx 5 (res23) (arg1) (rt24) = .ok res25 rt26) →
    (methodParts (g17) (rt26) = .ok none (rt26)) →
    (isFunction (g17) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [res21, res25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg1 g3 call5 g9 g11 call13 g17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Vec2D___rmul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "float" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "NotImplemented" r = .ok g17 { r with rt := rt18 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (g17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_Vec2D___rmul___wp : w17bm_Lib_turtle_py_Vec2D___rmul___spec := by
  unfold w17bm_Lib_turtle_py_Vec2D___rmul___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py___methodDict_code : Code :=
{
  name := "__methodDict"
  qualname := "__methodDict"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Helper function for Scrolled Canvas."]
  names := #["list", "__bases__", "reverse", "__methodDict", "__dict__", "items", "type", "types", "FunctionType"]
  localsplusnames := #["cls", "_dict", "baseList", "_super", "key", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 81 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py___methodDict_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py___methodDict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt14 rt15 rt16 rt18 rt22 rt25 rt26 : Rt) (g1 arg0 a4 call5 m8 self9 call10 it12 idx13 a17 m19 self20 call21 it23 idx24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py___methodDict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "__bases__" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "reverse" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt11) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "items" (rt16) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call21) : RM (List Val)) (rt22) = .ok [it23, idx24] rt25) →
    (∀ e, (virtualNext e (it23) (idx24) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt11 rt14 rt17 rt19 rt21 rt22 rt23 rt25 rt29 rt32 rt33 : Rt) (g1 arg0 a4 call5 m8 self9 call10 it12 idx13 item15 idx16 g18 arg1 call20 a24 m26 self27 call28 it30 idx31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py___methodDict_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "__bases__" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call5) "reverse" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt11) = .ok [it12, idx13] rt14) →
    (∀ e, (virtualNext e (it12) (idx13) : RM (Option (Val × Val))) (rt14) = .ok (some (item15, idx16)) rt17) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "__methodDict" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (g18) (rt19) = .ok none (rt19)) →
    (isFunction (g18) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [item15, arg1]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ((rt21).pendingExc = .null) →
    (∀ e, (virtualNext e (it12) (idx16) : RM (Option (Val × Val))) (rt21) = .ok none rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "items" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) []) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call28) : RM (List Val)) (rt29) = .ok [it30, idx31] rt32) →
    (∀ e, (virtualNext e (it30) (idx31) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py___methodDict_wp : w17bm_Lib_turtle_py___methodDict_spec := by
  unfold w17bm_Lib_turtle_py___methodDict_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_ScrolledCanvas_reset_code (k_1 : Val) : Code :=
{
  name := "reset"
  qualname := "ScrolledCanvas.reset"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Adjust canvas size, background color and scrollbars.", k_1, .float (UInt64.ofNat 4602678819172646912)]
  names := #["canvwidth", "canvheight", "bg", "_canvas", "config", "xview_moveto", "width", "yview_moveto", "height", "adjustScrolls"]
  localsplusnames := #["self", "canvwidth", "canvheight", "bg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 30 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 30 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_ScrolledCanvas_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt6 rt8 rt9 rt10 rt12 rt15 rt18 rt20 rt21 rt24 rt26 rt27 rt30 rt31 rt34 rt37 rt38 rt40 rt43 rt45 rt48 rt50 rt52 rt53 rt56 rt58 rt59 rt61 rt64 rt66 rt69 rt71 rt73 rt74 rt77 rt79 rt80 rt84 : Rt) (k_1 arg1 arg0 arg2 arg3 a11 m13 self14 a16 neg17 res19 a22 neg23 res25 a28 res29 a32 res33 callkw36 a39 m41 self42 a44 a46 res47 res49 res51 a54 res55 call57 a60 m62 self63 a65 a67 res68 res70 res72 a75 res76 call78 m81 self82 call83 : Val) (kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.isTrue ctx (arg2) (rt3) = .ok true rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt5) = .ok () rt6) →
    (∀ ctx, om.isTrue ctx (arg3) (rt6) = .ok true rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "bg" (arg3) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (a11) "config" (rt10) = .ok (m13, self14) rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt12) = .ok a16 rt15) →
    (∀ ctx, om.negative ctx (a16) (rt15) = .ok neg17 rt18) →
    (∀ ctx, om.binaryOp ctx 2 (neg17) (Val.int 2) (rt18) = .ok res19 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.negative ctx (a22) (rt21) = .ok neg23 rt24) →
    (∀ ctx, om.binaryOp ctx 2 (neg23) (Val.int 2) (rt24) = .ok res25 rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.binaryOp ctx 2 (a28) (Val.int 2) (rt27) = .ok res29 rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.binaryOp ctx 2 (a32) (Val.int 2) (rt31) = .ok res33 rt34) →
    (kwNames (k_1) ({ rt34 with heap := (rt34).heap.push (.tuple ([res19, res25, res29, res33] : List Val).toArray) }) = .ok kw35 ({ rt34 with heap := (rt34).heap.push (.tuple ([res19, res25, res29, res33] : List Val).toArray) })) →
    (methodParts (m13) ({ rt34 with heap := (rt34).heap.push (.tuple ([res19, res25, res29, res33] : List Val).toArray) }) = .ok none ({ rt34 with heap := (rt34).heap.push (.tuple ([res19, res25, res29, res33] : List Val).toArray) })) →
    (isFunction (m13) ({ rt34 with heap := (rt34).heap.push (.tuple ([res19, res25, res29, res33] : List Val).toArray) }) = .ok false ({ rt34 with heap := (rt34).heap.push (.tuple ([res19, res25, res29, res33] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg3, .ref (rt34).heap.size]) kw35 ({ rt34 with heap := (rt34).heap.push (.tuple ([res19, res25, res29, res33] : List Val).toArray) }) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt37) = .ok a39 rt38) →
    (∀ ctx, om.getMethod ctx (a39) "xview_moveto" (rt38) = .ok (m41, self42) rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt40) = .ok a44 rt43) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt43) = .ok a46 rt45) →
    (∀ ctx, om.binaryOp ctx 10 (a44) (a46) (rt45) = .ok res47 rt48) →
    (∀ ctx, om.binaryOp ctx 0 (res47) (Val.int 30) (rt48) = .ok res49 rt50) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res49) (rt50) = .ok res51 rt52) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt52) = .ok a54 rt53) →
    (∀ ctx, om.binaryOp ctx 11 (res51) (a54) (rt53) = .ok res55 rt56) →
    (methodParts (m41) (rt56) = .ok none (rt56)) →
    (isFunction (m41) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [res55]) [] (rt56) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt58) = .ok a60 rt59) →
    (∀ ctx, om.getMethod ctx (a60) "yview_moveto" (rt59) = .ok (m62, self63) rt61) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt61) = .ok a65 rt64) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt64) = .ok a67 rt66) →
    (∀ ctx, om.binaryOp ctx 10 (a65) (a67) (rt66) = .ok res68 rt69) →
    (∀ ctx, om.binaryOp ctx 0 (res68) (Val.int 30) (rt69) = .ok res70 rt71) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res70) (rt71) = .ok res72 rt73) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt73) = .ok a75 rt74) →
    (∀ ctx, om.binaryOp ctx 11 (res72) (a75) (rt74) = .ok res76 rt77) →
    (methodParts (m62) (rt77) = .ok none (rt77)) →
    (isFunction (m62) (rt77) = .ok false (rt77)) →
    (∀ ctx, om.call ctx (m62) (withSelf (self63) [res76]) [] (rt77) = .ok call78 rt79) →
    (rt79.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt79) = .ok (m81, self82) rt80) →
    (methodParts (m81) (rt80) = .ok none (rt80)) →
    (isFunction (m81) (rt80) = .ok false (rt80)) →
    (∀ ctx, om.call ctx (m81) (withSelf (self82) []) [] (rt80) = .ok call83 rt84) →
    (rt84.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 86) f none rt = .ok (.none) { rt84 with pyRecursionRemaining := (rt84).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt6 rt8 rt9 rt11 rt14 rt17 rt19 rt20 rt23 rt25 rt26 rt29 rt30 rt33 rt36 rt37 rt39 rt42 rt44 rt47 rt49 rt51 rt52 rt55 rt57 rt58 rt60 rt63 rt65 rt68 rt70 rt72 rt73 rt76 rt78 rt79 rt83 : Rt) (k_1 arg1 arg0 arg2 arg3 a10 m12 self13 a15 neg16 res18 a21 neg22 res24 a27 res28 a31 res32 callkw35 a38 m40 self41 a43 a45 res46 res48 res50 a53 res54 call56 a59 m61 self62 a64 a66 res67 res69 res71 a74 res75 call77 m80 self81 call82 : Val) (kw34 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.isTrue ctx (arg2) (rt3) = .ok true rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt5) = .ok () rt6) →
    (∀ ctx, om.isTrue ctx (arg3) (rt6) = .ok false rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "config" (rt9) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt11) = .ok a15 rt14) →
    (∀ ctx, om.negative ctx (a15) (rt14) = .ok neg16 rt17) →
    (∀ ctx, om.binaryOp ctx 2 (neg16) (Val.int 2) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.negative ctx (a21) (rt20) = .ok neg22 rt23) →
    (∀ ctx, om.binaryOp ctx 2 (neg22) (Val.int 2) (rt23) = .ok res24 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.binaryOp ctx 2 (a27) (Val.int 2) (rt26) = .ok res28 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.binaryOp ctx 2 (a31) (Val.int 2) (rt30) = .ok res32 rt33) →
    (kwNames (k_1) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok kw34 ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (methodParts (m12) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok none ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (isFunction (m12) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok false ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg3, .ref (rt33).heap.size]) kw34 ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok callkw35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "xview_moveto" (rt37) = .ok (m40, self41) rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt39) = .ok a43 rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt42) = .ok a45 rt44) →
    (∀ ctx, om.binaryOp ctx 10 (a43) (a45) (rt44) = .ok res46 rt47) →
    (∀ ctx, om.binaryOp ctx 0 (res46) (Val.int 30) (rt47) = .ok res48 rt49) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res48) (rt49) = .ok res50 rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.binaryOp ctx 11 (res50) (a53) (rt52) = .ok res54 rt55) →
    (methodParts (m40) (rt55) = .ok none (rt55)) →
    (isFunction (m40) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [res54]) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.getMethod ctx (a59) "yview_moveto" (rt58) = .ok (m61, self62) rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt60) = .ok a64 rt63) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt63) = .ok a66 rt65) →
    (∀ ctx, om.binaryOp ctx 10 (a64) (a66) (rt65) = .ok res67 rt68) →
    (∀ ctx, om.binaryOp ctx 0 (res67) (Val.int 30) (rt68) = .ok res69 rt70) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res69) (rt70) = .ok res71 rt72) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt72) = .ok a74 rt73) →
    (∀ ctx, om.binaryOp ctx 11 (res71) (a74) (rt73) = .ok res75 rt76) →
    (methodParts (m61) (rt76) = .ok none (rt76)) →
    (isFunction (m61) (rt76) = .ok false (rt76)) →
    (∀ ctx, om.call ctx (m61) (withSelf (self62) [res75]) [] (rt76) = .ok call77 rt78) →
    (rt78.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt78) = .ok (m80, self81) rt79) →
    (methodParts (m80) (rt79) = .ok none (rt79)) →
    (isFunction (m80) (rt79) = .ok false (rt79)) →
    (∀ ctx, om.call ctx (m80) (withSelf (self81) []) [] (rt79) = .ok call82 rt83) →
    (rt83.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 83) f none rt = .ok (.none) { rt83 with pyRecursionRemaining := (rt83).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt8 rt9 rt11 rt14 rt17 rt19 rt20 rt23 rt25 rt26 rt29 rt30 rt33 rt36 rt37 rt39 rt42 rt44 rt47 rt49 rt51 rt52 rt55 rt57 rt58 rt60 rt63 rt65 rt68 rt70 rt72 rt73 rt76 rt78 rt79 rt83 : Rt) (k_1 arg1 arg0 arg2 arg3 a10 m12 self13 a15 neg16 res18 a21 neg22 res24 a27 res28 a31 res32 callkw35 a38 m40 self41 a43 a45 res46 res48 res50 a53 res54 call56 a59 m61 self62 a64 a66 res67 res69 res71 a74 res75 call77 m80 self81 call82 : Val) (kw34 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.isTrue ctx (arg2) (rt3) = .ok false rt5) →
    (∀ ctx, om.isTrue ctx (arg3) (rt5) = .ok true rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "bg" (arg3) (rt7) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "config" (rt9) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt11) = .ok a15 rt14) →
    (∀ ctx, om.negative ctx (a15) (rt14) = .ok neg16 rt17) →
    (∀ ctx, om.binaryOp ctx 2 (neg16) (Val.int 2) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.negative ctx (a21) (rt20) = .ok neg22 rt23) →
    (∀ ctx, om.binaryOp ctx 2 (neg22) (Val.int 2) (rt23) = .ok res24 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.binaryOp ctx 2 (a27) (Val.int 2) (rt26) = .ok res28 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.binaryOp ctx 2 (a31) (Val.int 2) (rt30) = .ok res32 rt33) →
    (kwNames (k_1) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok kw34 ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (methodParts (m12) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok none ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (isFunction (m12) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok false ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg3, .ref (rt33).heap.size]) kw34 ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok callkw35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "xview_moveto" (rt37) = .ok (m40, self41) rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt39) = .ok a43 rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt42) = .ok a45 rt44) →
    (∀ ctx, om.binaryOp ctx 10 (a43) (a45) (rt44) = .ok res46 rt47) →
    (∀ ctx, om.binaryOp ctx 0 (res46) (Val.int 30) (rt47) = .ok res48 rt49) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res48) (rt49) = .ok res50 rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.binaryOp ctx 11 (res50) (a53) (rt52) = .ok res54 rt55) →
    (methodParts (m40) (rt55) = .ok none (rt55)) →
    (isFunction (m40) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [res54]) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.getMethod ctx (a59) "yview_moveto" (rt58) = .ok (m61, self62) rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt60) = .ok a64 rt63) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt63) = .ok a66 rt65) →
    (∀ ctx, om.binaryOp ctx 10 (a64) (a66) (rt65) = .ok res67 rt68) →
    (∀ ctx, om.binaryOp ctx 0 (res67) (Val.int 30) (rt68) = .ok res69 rt70) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res69) (rt70) = .ok res71 rt72) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt72) = .ok a74 rt73) →
    (∀ ctx, om.binaryOp ctx 11 (res71) (a74) (rt73) = .ok res75 rt76) →
    (methodParts (m61) (rt76) = .ok none (rt76)) →
    (isFunction (m61) (rt76) = .ok false (rt76)) →
    (∀ ctx, om.call ctx (m61) (withSelf (self62) [res75]) [] (rt76) = .ok call77 rt78) →
    (rt78.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt78) = .ok (m80, self81) rt79) →
    (methodParts (m80) (rt79) = .ok none (rt79)) →
    (isFunction (m80) (rt79) = .ok false (rt79)) →
    (∀ ctx, om.call ctx (m80) (withSelf (self81) []) [] (rt79) = .ok call82 rt83) →
    (rt83.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 83) f none rt = .ok (.none) { rt83 with pyRecursionRemaining := (rt83).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt8 rt10 rt13 rt16 rt18 rt19 rt22 rt24 rt25 rt28 rt29 rt32 rt35 rt36 rt38 rt41 rt43 rt46 rt48 rt50 rt51 rt54 rt56 rt57 rt59 rt62 rt64 rt67 rt69 rt71 rt72 rt75 rt77 rt78 rt82 : Rt) (k_1 arg1 arg0 arg2 arg3 a9 m11 self12 a14 neg15 res17 a20 neg21 res23 a26 res27 a30 res31 callkw34 a37 m39 self40 a42 a44 res45 res47 res49 a52 res53 call55 a58 m60 self61 a63 a65 res66 res68 res70 a73 res74 call76 m79 self80 call81 : Val) (kw33 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.isTrue ctx (arg2) (rt3) = .ok false rt5) →
    (∀ ctx, om.isTrue ctx (arg3) (rt5) = .ok false rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "config" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt10) = .ok a14 rt13) →
    (∀ ctx, om.negative ctx (a14) (rt13) = .ok neg15 rt16) →
    (∀ ctx, om.binaryOp ctx 2 (neg15) (Val.int 2) (rt16) = .ok res17 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.negative ctx (a20) (rt19) = .ok neg21 rt22) →
    (∀ ctx, om.binaryOp ctx 2 (neg21) (Val.int 2) (rt22) = .ok res23 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.binaryOp ctx 2 (a26) (Val.int 2) (rt25) = .ok res27 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.binaryOp ctx 2 (a30) (Val.int 2) (rt29) = .ok res31 rt32) →
    (kwNames (k_1) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok kw33 ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (methodParts (m11) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok none ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (isFunction (m11) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok false ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg3, .ref (rt32).heap.size]) kw33 ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok callkw34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "xview_moveto" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt38) = .ok a42 rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt41) = .ok a44 rt43) →
    (∀ ctx, om.binaryOp ctx 10 (a42) (a44) (rt43) = .ok res45 rt46) →
    (∀ ctx, om.binaryOp ctx 0 (res45) (Val.int 30) (rt46) = .ok res47 rt48) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res47) (rt48) = .ok res49 rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.binaryOp ctx 11 (res49) (a52) (rt51) = .ok res53 rt54) →
    (methodParts (m39) (rt54) = .ok none (rt54)) →
    (isFunction (m39) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [res53]) [] (rt54) = .ok call55 rt56) →
    (rt56.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt56) = .ok a58 rt57) →
    (∀ ctx, om.getMethod ctx (a58) "yview_moveto" (rt57) = .ok (m60, self61) rt59) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt59) = .ok a63 rt62) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt62) = .ok a65 rt64) →
    (∀ ctx, om.binaryOp ctx 10 (a63) (a65) (rt64) = .ok res66 rt67) →
    (∀ ctx, om.binaryOp ctx 0 (res66) (Val.int 30) (rt67) = .ok res68 rt69) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res68) (rt69) = .ok res70 rt71) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt71) = .ok a73 rt72) →
    (∀ ctx, om.binaryOp ctx 11 (res70) (a73) (rt72) = .ok res74 rt75) →
    (methodParts (m60) (rt75) = .ok none (rt75)) →
    (isFunction (m60) (rt75) = .ok false (rt75)) →
    (∀ ctx, om.call ctx (m60) (withSelf (self61) [res74]) [] (rt75) = .ok call76 rt77) →
    (rt77.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt77) = .ok (m79, self80) rt78) →
    (methodParts (m79) (rt78) = .ok none (rt78)) →
    (isFunction (m79) (rt78) = .ok false (rt78)) →
    (∀ ctx, om.call ctx (m79) (withSelf (self80) []) [] (rt78) = .ok call81 rt82) →
    (rt82.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 80) f none rt = .ok (.none) { rt82 with pyRecursionRemaining := (rt82).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt9 rt11 rt14 rt17 rt19 rt20 rt23 rt25 rt26 rt29 rt30 rt33 rt36 rt37 rt39 rt42 rt44 rt47 rt49 rt51 rt52 rt55 rt57 rt58 rt60 rt63 rt65 rt68 rt70 rt72 rt73 rt76 rt78 rt79 rt83 : Rt) (k_1 arg1 arg2 arg0 arg3 a10 m12 self13 a15 neg16 res18 a21 neg22 res24 a27 res28 a31 res32 callkw35 a38 m40 self41 a43 a45 res46 res48 res50 a53 res54 call56 a59 m61 self62 a64 a66 res67 res69 res71 a74 res75 call77 m80 self81 call82 : Val) (kw34 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg2) (rt2) = .ok true rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt4) = .ok () rt5) →
    (∀ ctx, om.isTrue ctx (arg3) (rt5) = .ok true rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "bg" (arg3) (rt7) = .ok () rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "config" (rt9) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt11) = .ok a15 rt14) →
    (∀ ctx, om.negative ctx (a15) (rt14) = .ok neg16 rt17) →
    (∀ ctx, om.binaryOp ctx 2 (neg16) (Val.int 2) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.negative ctx (a21) (rt20) = .ok neg22 rt23) →
    (∀ ctx, om.binaryOp ctx 2 (neg22) (Val.int 2) (rt23) = .ok res24 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.binaryOp ctx 2 (a27) (Val.int 2) (rt26) = .ok res28 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.binaryOp ctx 2 (a31) (Val.int 2) (rt30) = .ok res32 rt33) →
    (kwNames (k_1) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok kw34 ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (methodParts (m12) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok none ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (isFunction (m12) ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok false ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg3, .ref (rt33).heap.size]) kw34 ({ rt33 with heap := (rt33).heap.push (.tuple ([res18, res24, res28, res32] : List Val).toArray) }) = .ok callkw35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.getMethod ctx (a38) "xview_moveto" (rt37) = .ok (m40, self41) rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt39) = .ok a43 rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt42) = .ok a45 rt44) →
    (∀ ctx, om.binaryOp ctx 10 (a43) (a45) (rt44) = .ok res46 rt47) →
    (∀ ctx, om.binaryOp ctx 0 (res46) (Val.int 30) (rt47) = .ok res48 rt49) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res48) (rt49) = .ok res50 rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.binaryOp ctx 11 (res50) (a53) (rt52) = .ok res54 rt55) →
    (methodParts (m40) (rt55) = .ok none (rt55)) →
    (isFunction (m40) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [res54]) [] (rt55) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.getMethod ctx (a59) "yview_moveto" (rt58) = .ok (m61, self62) rt60) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt60) = .ok a64 rt63) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt63) = .ok a66 rt65) →
    (∀ ctx, om.binaryOp ctx 10 (a64) (a66) (rt65) = .ok res67 rt68) →
    (∀ ctx, om.binaryOp ctx 0 (res67) (Val.int 30) (rt68) = .ok res69 rt70) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res69) (rt70) = .ok res71 rt72) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt72) = .ok a74 rt73) →
    (∀ ctx, om.binaryOp ctx 11 (res71) (a74) (rt73) = .ok res75 rt76) →
    (methodParts (m61) (rt76) = .ok none (rt76)) →
    (isFunction (m61) (rt76) = .ok false (rt76)) →
    (∀ ctx, om.call ctx (m61) (withSelf (self62) [res75]) [] (rt76) = .ok call77 rt78) →
    (rt78.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt78) = .ok (m80, self81) rt79) →
    (methodParts (m80) (rt79) = .ok none (rt79)) →
    (isFunction (m80) (rt79) = .ok false (rt79)) →
    (∀ ctx, om.call ctx (m80) (withSelf (self81) []) [] (rt79) = .ok call82 rt83) →
    (rt83.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 83) f none rt = .ok (.none) { rt83 with pyRecursionRemaining := (rt83).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt10 rt13 rt16 rt18 rt19 rt22 rt24 rt25 rt28 rt29 rt32 rt35 rt36 rt38 rt41 rt43 rt46 rt48 rt50 rt51 rt54 rt56 rt57 rt59 rt62 rt64 rt67 rt69 rt71 rt72 rt75 rt77 rt78 rt82 : Rt) (k_1 arg1 arg2 arg0 arg3 a9 m11 self12 a14 neg15 res17 a20 neg21 res23 a26 res27 a30 res31 callkw34 a37 m39 self40 a42 a44 res45 res47 res49 a52 res53 call55 a58 m60 self61 a63 a65 res66 res68 res70 a73 res74 call76 m79 self80 call81 : Val) (kw33 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg2) (rt2) = .ok true rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt4) = .ok () rt5) →
    (∀ ctx, om.isTrue ctx (arg3) (rt5) = .ok false rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "config" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt10) = .ok a14 rt13) →
    (∀ ctx, om.negative ctx (a14) (rt13) = .ok neg15 rt16) →
    (∀ ctx, om.binaryOp ctx 2 (neg15) (Val.int 2) (rt16) = .ok res17 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.negative ctx (a20) (rt19) = .ok neg21 rt22) →
    (∀ ctx, om.binaryOp ctx 2 (neg21) (Val.int 2) (rt22) = .ok res23 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.binaryOp ctx 2 (a26) (Val.int 2) (rt25) = .ok res27 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.binaryOp ctx 2 (a30) (Val.int 2) (rt29) = .ok res31 rt32) →
    (kwNames (k_1) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok kw33 ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (methodParts (m11) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok none ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (isFunction (m11) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok false ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg3, .ref (rt32).heap.size]) kw33 ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok callkw34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "xview_moveto" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt38) = .ok a42 rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt41) = .ok a44 rt43) →
    (∀ ctx, om.binaryOp ctx 10 (a42) (a44) (rt43) = .ok res45 rt46) →
    (∀ ctx, om.binaryOp ctx 0 (res45) (Val.int 30) (rt46) = .ok res47 rt48) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res47) (rt48) = .ok res49 rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.binaryOp ctx 11 (res49) (a52) (rt51) = .ok res53 rt54) →
    (methodParts (m39) (rt54) = .ok none (rt54)) →
    (isFunction (m39) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [res53]) [] (rt54) = .ok call55 rt56) →
    (rt56.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt56) = .ok a58 rt57) →
    (∀ ctx, om.getMethod ctx (a58) "yview_moveto" (rt57) = .ok (m60, self61) rt59) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt59) = .ok a63 rt62) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt62) = .ok a65 rt64) →
    (∀ ctx, om.binaryOp ctx 10 (a63) (a65) (rt64) = .ok res66 rt67) →
    (∀ ctx, om.binaryOp ctx 0 (res66) (Val.int 30) (rt67) = .ok res68 rt69) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res68) (rt69) = .ok res70 rt71) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt71) = .ok a73 rt72) →
    (∀ ctx, om.binaryOp ctx 11 (res70) (a73) (rt72) = .ok res74 rt75) →
    (methodParts (m60) (rt75) = .ok none (rt75)) →
    (isFunction (m60) (rt75) = .ok false (rt75)) →
    (∀ ctx, om.call ctx (m60) (withSelf (self61) [res74]) [] (rt75) = .ok call76 rt77) →
    (rt77.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt77) = .ok (m79, self80) rt78) →
    (methodParts (m79) (rt78) = .ok none (rt78)) →
    (isFunction (m79) (rt78) = .ok false (rt78)) →
    (∀ ctx, om.call ctx (m79) (withSelf (self80) []) [] (rt78) = .ok call81 rt82) →
    (rt82.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 80) f none rt = .ok (.none) { rt82 with pyRecursionRemaining := (rt82).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt8 rt10 rt13 rt16 rt18 rt19 rt22 rt24 rt25 rt28 rt29 rt32 rt35 rt36 rt38 rt41 rt43 rt46 rt48 rt50 rt51 rt54 rt56 rt57 rt59 rt62 rt64 rt67 rt69 rt71 rt72 rt75 rt77 rt78 rt82 : Rt) (k_1 arg1 arg2 arg3 arg0 a9 m11 self12 a14 neg15 res17 a20 neg21 res23 a26 res27 a30 res31 callkw34 a37 m39 self40 a42 a44 res45 res47 res49 a52 res53 call55 a58 m60 self61 a63 a65 res66 res68 res70 a73 res74 call76 m79 self80 call81 : Val) (kw33 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg2) (rt2) = .ok false rt4) →
    (∀ ctx, om.isTrue ctx (arg3) (rt4) = .ok true rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "bg" (arg3) (rt6) = .ok () rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "config" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt10) = .ok a14 rt13) →
    (∀ ctx, om.negative ctx (a14) (rt13) = .ok neg15 rt16) →
    (∀ ctx, om.binaryOp ctx 2 (neg15) (Val.int 2) (rt16) = .ok res17 rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.negative ctx (a20) (rt19) = .ok neg21 rt22) →
    (∀ ctx, om.binaryOp ctx 2 (neg21) (Val.int 2) (rt22) = .ok res23 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.binaryOp ctx 2 (a26) (Val.int 2) (rt25) = .ok res27 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.binaryOp ctx 2 (a30) (Val.int 2) (rt29) = .ok res31 rt32) →
    (kwNames (k_1) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok kw33 ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (methodParts (m11) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok none ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (isFunction (m11) ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok false ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg3, .ref (rt32).heap.size]) kw33 ({ rt32 with heap := (rt32).heap.push (.tuple ([res17, res23, res27, res31] : List Val).toArray) }) = .ok callkw34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "xview_moveto" (rt36) = .ok (m39, self40) rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt38) = .ok a42 rt41) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt41) = .ok a44 rt43) →
    (∀ ctx, om.binaryOp ctx 10 (a42) (a44) (rt43) = .ok res45 rt46) →
    (∀ ctx, om.binaryOp ctx 0 (res45) (Val.int 30) (rt46) = .ok res47 rt48) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res47) (rt48) = .ok res49 rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.binaryOp ctx 11 (res49) (a52) (rt51) = .ok res53 rt54) →
    (methodParts (m39) (rt54) = .ok none (rt54)) →
    (isFunction (m39) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [res53]) [] (rt54) = .ok call55 rt56) →
    (rt56.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt56) = .ok a58 rt57) →
    (∀ ctx, om.getMethod ctx (a58) "yview_moveto" (rt57) = .ok (m60, self61) rt59) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt59) = .ok a63 rt62) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt62) = .ok a65 rt64) →
    (∀ ctx, om.binaryOp ctx 10 (a63) (a65) (rt64) = .ok res66 rt67) →
    (∀ ctx, om.binaryOp ctx 0 (res66) (Val.int 30) (rt67) = .ok res68 rt69) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res68) (rt69) = .ok res70 rt71) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt71) = .ok a73 rt72) →
    (∀ ctx, om.binaryOp ctx 11 (res70) (a73) (rt72) = .ok res74 rt75) →
    (methodParts (m60) (rt75) = .ok none (rt75)) →
    (isFunction (m60) (rt75) = .ok false (rt75)) →
    (∀ ctx, om.call ctx (m60) (withSelf (self61) [res74]) [] (rt75) = .ok call76 rt77) →
    (rt77.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt77) = .ok (m79, self80) rt78) →
    (methodParts (m79) (rt78) = .ok none (rt78)) →
    (isFunction (m79) (rt78) = .ok false (rt78)) →
    (∀ ctx, om.call ctx (m79) (withSelf (self80) []) [] (rt78) = .ok call81 rt82) →
    (rt82.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 80) f none rt = .ok (.none) { rt82 with pyRecursionRemaining := (rt82).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 rt9 rt12 rt15 rt17 rt18 rt21 rt23 rt24 rt27 rt28 rt31 rt34 rt35 rt37 rt40 rt42 rt45 rt47 rt49 rt50 rt53 rt55 rt56 rt58 rt61 rt63 rt66 rt68 rt70 rt71 rt74 rt76 rt77 rt81 : Rt) (k_1 arg1 arg2 arg3 arg0 a8 m10 self11 a13 neg14 res16 a19 neg20 res22 a25 res26 a29 res30 callkw33 a36 m38 self39 a41 a43 res44 res46 res48 a51 res52 call54 a57 m59 self60 a62 a64 res65 res67 res69 a72 res73 call75 m78 self79 call80 : Val) (kw32 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_ScrolledCanvas_reset_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.isTrue ctx (arg2) (rt2) = .ok false rt4) →
    (∀ ctx, om.isTrue ctx (arg3) (rt4) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "config" (rt7) = .ok (m10, self11) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt9) = .ok a13 rt12) →
    (∀ ctx, om.negative ctx (a13) (rt12) = .ok neg14 rt15) →
    (∀ ctx, om.binaryOp ctx 2 (neg14) (Val.int 2) (rt15) = .ok res16 rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.negative ctx (a19) (rt18) = .ok neg20 rt21) →
    (∀ ctx, om.binaryOp ctx 2 (neg20) (Val.int 2) (rt21) = .ok res22 rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.binaryOp ctx 2 (a25) (Val.int 2) (rt24) = .ok res26 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.binaryOp ctx 2 (a29) (Val.int 2) (rt28) = .ok res30 rt31) →
    (kwNames (k_1) ({ rt31 with heap := (rt31).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) }) = .ok kw32 ({ rt31 with heap := (rt31).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) })) →
    (methodParts (m10) ({ rt31 with heap := (rt31).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) }) = .ok none ({ rt31 with heap := (rt31).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) })) →
    (isFunction (m10) ({ rt31 with heap := (rt31).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) }) = .ok false ({ rt31 with heap := (rt31).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [arg3, .ref (rt31).heap.size]) kw32 ({ rt31 with heap := (rt31).heap.push (.tuple ([res16, res22, res26, res30] : List Val).toArray) }) = .ok callkw33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "xview_moveto" (rt35) = .ok (m38, self39) rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt37) = .ok a41 rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "width" (rt40) = .ok a43 rt42) →
    (∀ ctx, om.binaryOp ctx 10 (a41) (a43) (rt42) = .ok res44 rt45) →
    (∀ ctx, om.binaryOp ctx 0 (res44) (Val.int 30) (rt45) = .ok res46 rt47) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res46) (rt47) = .ok res48 rt49) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt49) = .ok a51 rt50) →
    (∀ ctx, om.binaryOp ctx 11 (res48) (a51) (rt50) = .ok res52 rt53) →
    (methodParts (m38) (rt53) = .ok none (rt53)) →
    (isFunction (m38) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [res52]) [] (rt53) = .ok call54 rt55) →
    (rt55.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_canvas" (rt55) = .ok a57 rt56) →
    (∀ ctx, om.getMethod ctx (a57) "yview_moveto" (rt56) = .ok (m59, self60) rt58) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt58) = .ok a62 rt61) →
    (∀ ctx, om.getAttr ctx (arg0) "height" (rt61) = .ok a64 rt63) →
    (∀ ctx, om.binaryOp ctx 10 (a62) (a64) (rt63) = .ok res65 rt66) →
    (∀ ctx, om.binaryOp ctx 0 (res65) (Val.int 30) (rt66) = .ok res67 rt68) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (res67) (rt68) = .ok res69 rt70) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt70) = .ok a72 rt71) →
    (∀ ctx, om.binaryOp ctx 11 (res69) (a72) (rt71) = .ok res73 rt74) →
    (methodParts (m59) (rt74) = .ok none (rt74)) →
    (isFunction (m59) (rt74) = .ok false (rt74)) →
    (∀ ctx, om.call ctx (m59) (withSelf (self60) [res73]) [] (rt74) = .ok call75 rt76) →
    (rt76.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "adjustScrolls" (rt76) = .ok (m78, self79) rt77) →
    (methodParts (m78) (rt77) = .ok none (rt77)) →
    (isFunction (m78) (rt77) = .ok false (rt77)) →
    (∀ ctx, om.call ctx (m78) (withSelf (self79) []) [] (rt77) = .ok call80 rt81) →
    (rt81.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 77) f none rt = .ok (.none) { rt81 with pyRecursionRemaining := (rt81).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_ScrolledCanvas_reset_wp : w17bm_Lib_turtle_py_ScrolledCanvas_reset_spec := by
  unfold w17bm_Lib_turtle_py_ScrolledCanvas_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreenBase___init___code (k_2 : Val) : Code :=
{
  name := "__init__"
  qualname := "TurtleScreenBase.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "width", .str "height", k_2, .float (UInt64.ofNat 4607182418800017408)]
  names := #["cv", "isinstance", "ScrolledCanvas", "canvwidth", "canvheight", "int", "cget", "config", "xscale", "yscale", "_updating"]
  localsplusnames := #["self", "cv", "w", "h"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 134 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .COPY, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreenBase___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase___init___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "cv" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt10 rt12 rt14 rt16 rt18 rt19 rt20 rt21 rt22 : Rt) (k_2 arg1 arg0 g2 g4 call6 a11 a13 a15 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase___init___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "cv" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "isinstance" r = .ok g2 { r with rt := rt3 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g4 { r with rt := rt5 }) →
    (methodParts (g2) (rt5) = .ok none (rt5)) →
    (isFunction (g2) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [arg1, g4]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok true rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "canvwidth" (rt10) = .ok a13 rt12) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.getAttr ctx (a15) "canvheight" (rt14) = .ok a17 rt16) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (a13) (rt16) = .ok () rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (a17) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "xscale" (.float (UInt64.ofNat 4607182418800017408)) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "yscale" (.float (UInt64.ofNat 4607182418800017408)) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_updating" (.bool false) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt7 rt9 rt11 rt12 rt14 rt18 rt20 rt22 rt23 rt25 rt29 rt31 rt32 rt34 rt38 rt40 rt42 rt44 rt46 rt48 rt51 rt52 rt53 rt54 rt55 rt56 : Rt) (k_2 arg1 arg0 g2 g4 call6 g10 a13 m15 self16 call17 call19 g21 a24 m26 self27 call28 call30 a33 m35 self36 neg37 res39 neg41 res43 res45 res47 callkw50 : Val) (kw49 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase___init___code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "cv" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "isinstance" r = .ok g2 { r with rt := rt3 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g4 { r with rt := rt5 }) →
    (methodParts (g2) (rt5) = .ok none (rt5)) →
    (isFunction (g2) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g2) (withSelf (.null) [arg1, g4]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call6) (rt7) = .ok false rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "int" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "cget" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.str "width"]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g10) (rt18) = .ok none (rt18)) →
    (isFunction (g10) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "int" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "cget" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [.str "height"]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (methodParts (g21) (rt29) = .ok none (rt29)) →
    (isFunction (g21) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [call28]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.getMethod ctx (a33) "config" (rt32) = .ok (m35, self36) rt34) →
    (∀ ctx, om.negative ctx (call19) (rt34) = .ok neg37 rt38) →
    (∀ ctx, om.binaryOp ctx 2 (neg37) (Val.int 2) (rt38) = .ok res39 rt40) →
    (∀ ctx, om.negative ctx (call30) (rt40) = .ok neg41 rt42) →
    (∀ ctx, om.binaryOp ctx 2 (neg41) (Val.int 2) (rt42) = .ok res43 rt44) →
    (∀ ctx, om.binaryOp ctx 2 (call19) (Val.int 2) (rt44) = .ok res45 rt46) →
    (∀ ctx, om.binaryOp ctx 2 (call30) (Val.int 2) (rt46) = .ok res47 rt48) →
    (kwNames (k_2) ({ rt48 with heap := (rt48).heap.push (.tuple ([res39, res43, res45, res47] : List Val).toArray) }) = .ok kw49 ({ rt48 with heap := (rt48).heap.push (.tuple ([res39, res43, res45, res47] : List Val).toArray) })) →
    (methodParts (m35) ({ rt48 with heap := (rt48).heap.push (.tuple ([res39, res43, res45, res47] : List Val).toArray) }) = .ok none ({ rt48 with heap := (rt48).heap.push (.tuple ([res39, res43, res45, res47] : List Val).toArray) })) →
    (isFunction (m35) ({ rt48 with heap := (rt48).heap.push (.tuple ([res39, res43, res45, res47] : List Val).toArray) }) = .ok false ({ rt48 with heap := (rt48).heap.push (.tuple ([res39, res43, res45, res47] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [.ref (rt48).heap.size]) kw49 ({ rt48 with heap := (rt48).heap.push (.tuple ([res39, res43, res45, res47] : List Val).toArray) }) = .ok callkw50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (call19) (rt51) = .ok () rt52) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (call30) (rt52) = .ok () rt53) →
    (∀ ctx, om.setAttr ctx (arg0) "xscale" (.float (UInt64.ofNat 4607182418800017408)) (rt53) = .ok () rt54) →
    (∀ ctx, om.setAttr ctx (arg0) "yscale" (.float (UInt64.ofNat 4607182418800017408)) (rt54) = .ok () rt55) →
    (∀ ctx, om.setAttr ctx (arg0) "_updating" (.bool false) (rt55) = .ok () rt56) →
    ∀ fuel : Nat, evalFrame P om (fuel + 62) f none rt = .ok (.none) { rt56 with pyRecursionRemaining := (rt56).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreenBase___init___wp : w17bm_Lib_turtle_py_TurtleScreenBase___init___spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreenBase___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_code : Code :=
{
  name := "_iscolorstring"
  qualname := "TurtleScreenBase._iscolorstring"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Check if the string color is a legal Tkinter color string.\n        "]
  names := #["cv", "winfo_rgb", "TK", "TclError"]
  localsplusnames := #["self", "color", "ok"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 29, 34, 0, 162, 23, 61, 3, 188, 1, 61, 3]
}

def w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "cv" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "winfo_rgb" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.bool true) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (arg0 ev1 g3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cv" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TK" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TclError" (rt4) = .ok a6 rt5) →
    (checkExceptTypeValid (a6) (rt5) = .ok () rt7) →
    (givenMatches (ev1) 8 (a6) (rt7) = .ok true rt9) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 : Rt) (arg0 ev1 g3 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cv" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TK" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TclError" (rt4) = .ok a6 rt5) →
    (checkExceptTypeValid (a6) (rt5) = .ok () rt7) →
    (givenMatches (ev1) 8 (a6) (rt7) = .ok false rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt9)).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_wp : w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_code (k_1 : Val) : Code :=
{
  name := "_bgcolor"
  qualname := "TurtleScreenBase._bgcolor"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set canvas' backgroundcolor if color is not None,\nelse return backgroundcolor.", k_1, .str "bg"]
  names := #["cv", "config", "_update", "cget"]
  localsplusnames := #["self", "color"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 53 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (k_1 arg1 arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "cget" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.str "bg"]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call6) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt8 rt9 rt13 : Rt) (k_1 arg1 arg0 a2 m4 self5 callkw7 m10 self11 call12 : Val) (kw6 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "config" (rt1) = .ok (m4, self5) rt3) →
    (kwNames (k_1) (rt3) = .ok kw6 (rt3)) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) kw6 (rt3) = .ok callkw7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_update" (rt8) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_wp : w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreenBase__resize_code : Code :=
{
  name := "_resize"
  qualname := "TurtleScreenBase._resize"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Resize the canvas the turtles are drawing on.\n\nDoes not alter the drawing window.\n"]
  names := #["isinstance", "cv", "ScrolledCanvas", "canvwidth", "canvheight", "reset"]
  localsplusnames := #["self", "canvwidth", "canvheight", "bg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_LOAD_FAST, arg := 18 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .COPY, arg := 2 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 44 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreenBase__resize_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 : Rt) (g1 arg0 a4 g5 call7 a12 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt11) = .ok a14 rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.ref (rt13).heap.size) { { rt13 with heap := (rt13).heap.push (.tuple ([a12, a14] : List Val).toArray) } with pyRecursionRemaining := ({ rt13 with heap := (rt13).heap.push (.tuple ([a12, a14] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt15 rt17 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a12 a14 a16 a18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (arg3 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "canvwidth" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (a16) "canvheight" (rt15) = .ok a18 rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.ref (rt17).heap.size) { { rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) } with pyRecursionRemaining := ({ rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt17 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 a12 m14 self15 arg3 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 = .none) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "reset" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg1, arg2, arg3]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt14 rt18 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 a13 m15 self16 arg3 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 = .none) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "reset" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, arg2, arg3]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt14 rt18 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 a13 m15 self16 arg3 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt10) = .ok () rt11) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "reset" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, arg2, arg3]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt13 rt15 rt19 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 a14 m16 self17 arg3 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt10) = .ok () rt11) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "reset" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, arg2, arg3]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt17 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a12 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 = .none) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "reset" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg1, arg2, arg3]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt14 rt18 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 = .none) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "reset" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, arg2, arg3]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt14 rt18 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt10) = .ok () rt11) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "reset" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, arg2, arg3]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt13 rt15 rt19 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a14 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = false) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt10) = .ok () rt11) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "reset" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, arg2, arg3]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt13 rt17 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a12 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (arg3 ≠ .none) →
    (arg1 = .none) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "reset" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg1, arg2, arg3]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt14 rt18 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (arg3 ≠ .none) →
    (arg1 = .none) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "reset" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, arg2, arg3]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt14 rt18 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a13 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (arg3 ≠ .none) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt10) = .ok () rt11) →
    (arg2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getMethod ctx (a13) "reset" (rt12) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [arg1, arg2, arg3]) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt8 rt10 rt11 rt12 rt13 rt15 rt19 : Rt) (g1 arg0 a4 g5 call7 arg1 arg2 arg3 a14 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreenBase__resize_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt2) = .ok a4 rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "ScrolledCanvas" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) (rt6) = .ok none (rt6)) →
    (isFunction (g1) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, g5]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (((((if pyIs (rt10) (arg1) (arg2) then 1 else 0) ^^^ 0) != 0)) = true) →
    (((((if pyIs (rt10) (arg2) (arg3) then 1 else 0) ^^^ 0) != 0)) = true) →
    (arg3 ≠ .none) →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvwidth" (arg1) (rt10) = .ok () rt11) →
    (arg2 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "canvheight" (arg2) (rt11) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "reset" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, arg2, arg3]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreenBase__resize_wp : w17bm_Lib_turtle_py_TurtleScreenBase__resize_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreenBase__resize_spec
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
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_Shape___init___code : Code :=
{
  name := "__init__"
  qualname := "Shape.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "polygon", .str "image", .str "compound", .str "There is no shape type %s"]
  names := #["_type", "isinstance", "list", "tuple", "TK", "PhotoImage", "TurtleGraphicsError", "_data"]
  localsplusnames := #["self", "type_", "data"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 70 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .JUMP_FORWARD, arg := 28 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 18 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_Shape___init___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Shape___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_type" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w17bm_Lib_turtle_py_Shape___init___wp : w17bm_Lib_turtle_py_Shape___init___spec := by
  unfold w17bm_Lib_turtle_py_Shape___init___spec
  intros
  bytecode_wp


def w17bm_Lib_turtle_py_Tbuffer___init___code : Code :=
{
  name := "__init__"
  qualname := "Tbuffer.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["bufsize", "buffer", "ptr", "cumulate"]
  localsplusnames := #["self", "bufsize"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_Tbuffer___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Tbuffer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "bufsize" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt5 rt6 : Rt) (arg1 arg0 res2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Tbuffer___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "bufsize" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.binaryOp ctx 5 (.ref ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.size) (arg1) ({ { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }) = .ok res2 rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "buffer" (res2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "ptr" (.int (-1)) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "cumulate" (.bool false) (rt5) = .ok () rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_Tbuffer___init___wp : w17bm_Lib_turtle_py_Tbuffer___init___spec := by
  unfold w17bm_Lib_turtle_py_Tbuffer___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_Tbuffer_reset_code : Code :=
{
  name := "reset"
  qualname := "Tbuffer.reset"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["range", "bufsize", "buffer", "ptr"]
  localsplusnames := #["self", "bufsize", "i"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .JUMP_FORWARD, arg := 22 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .BUILD_LIST, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_Tbuffer_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Tbuffer_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "range" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt10 rt11 : Rt) (arg1 g1 arg0 a4 call5 it7 idx8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Tbuffer_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "range" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "ptr" (.int (-1)) (rt10) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Tbuffer_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "bufsize" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 53 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt5 : Rt) (arg1 arg0 res2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Tbuffer_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.setAttr ctx (arg0) "bufsize" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.binaryOp ctx 5 (.ref ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.size) (arg1) ({ { rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) } with heap := ({ rt1 with heap := (rt1).heap.push (.list ([.none] : List Val).toArray) }).heap.push (.list ([.ref (rt1).heap.size] : List Val).toArray) }) = .ok res2 rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "buffer" (res2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "ptr" (.int (-1)) (rt4) = .ok () rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt12 rt13 rt15 rt16 rt17 : Rt) (arg1 g1 arg0 a4 call5 it7 idx8 item10 idx11 a14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_Tbuffer_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "range" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "bufsize" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) (rt6) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok (some (item10, idx11)) rt12) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" ({ rt12 with heap := (rt12).heap.push (.list ([.none] : List Val).toArray) }) = .ok a14 rt13) →
    (∀ ctx, om.setItem ctx (a14) (item10) (.ref (rt12).heap.size) (rt13) = .ok () rt15) →
    ((rt15).pendingExc = .null) →
    (∀ e, (virtualNext e (it7) (idx11) : RM (Option (Val × Val))) (rt15) = .ok none rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "ptr" (.int (-1)) (rt16) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_Tbuffer_reset_wp : w17bm_Lib_turtle_py_Tbuffer_reset_spec := by
  unfold w17bm_Lib_turtle_py_Tbuffer_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreen_clear_code (k_6 : Val) (k_7 : Val) : Code :=
{
  name := "clear"
  qualname := "TurtleScreen.clear"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Delete all drawings and all turtles from the TurtleScreen.\n\nAliases: clear | clearscreen\n\nReset the now empty TurtleScreen to its initial state: white\nbackground, no background image, no event bindings and tracing on.\nAs a function, this method is only available under the name\nclearscreen. The function clear is derived from the Turtle method\nclear.\n\nExample (for a TurtleScreen instance named screen):\n    >>> screen.clearscreen()\n", .str "delay", .str "colormode", .str "all", .str "nopic", .str "white", k_6, k_7]
  names := #["_CFG", "_delayvalue", "_colormode", "_delete", "_createimage", "_bgpic", "_bgpicname", "_tracing", "_updatecounter", "_turtles", "bgcolor", "onclick", "onkeypress", "_keys", "onkey", "Turtle", "_pen"]
  localsplusnames := #["self", "btn", "key"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 41 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreen_clear_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_6 k_7 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_clear_code k_6 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CFG" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt11 rt15 rt16 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt30 rt33 rt34 rt35 rt39 rt40 rt43 rt46 rt47 rt49 rt50 : Rt) (k_6 k_7 g1 res3 arg0 g6 res8 m12 self13 call14 m17 self18 call19 m27 self28 call29 it31 idx32 m36 self37 call38 a41 res42 it44 idx45 g48 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_clear_code k_6 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CFG" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.binaryOp ctx 26 (g1) (.str "delay") (rt2) = .ok res3 rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_delayvalue" (res3) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_CFG" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.binaryOp ctx 26 (g6) (.str "colormode") (rt7) = .ok res8 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_colormode" (res8) (rt9) = .ok () rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "all"]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_createimage" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [.str ""]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpic" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpicname" (.str "nopic") (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (Val.int 1) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_updatecounter" (Val.int 0) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_turtles" (.ref (rt24).heap.size) ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) = .ok () rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "bgcolor" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "white"]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e c, (getIterStack e c (k_7) : RM (List Val)) (rt30) = .ok [it31, idx32] rt33) →
    (∀ e, (virtualNext e (it31) (idx32) : RM (Option (Val × Val))) (rt33) = .ok none rt34) →
    (∀ ctx, om.getMethod ctx (arg0) "onkeypress" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [.none]) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_keys" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.binaryOp ctx 26 (a41) (k_6) (rt40) = .ok res42 rt43) →
    (∀ e c, (getIterStack e c (res42) : RM (List Val)) (rt43) = .ok [it44, idx45] rt46) →
    (∀ e, (virtualNext e (it44) (idx45) : RM (Option (Val × Val))) (rt46) = .ok none rt47) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt47 → loadGlobal e "Turtle" r = .ok g48 { r with rt := rt49 }) →
    (∀ ctx, om.setAttr ctx (g48) "_pen" (.none) (rt49) = .ok () rt50) →
    ∀ fuel : Nat, evalFrame P om (fuel + 61) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt11 rt15 rt16 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt30 rt33 rt36 rt37 rt41 rt42 rt43 rt47 rt48 rt51 rt54 rt55 rt57 rt58 : Rt) (k_6 k_7 g1 res3 arg0 g6 res8 m12 self13 call14 m17 self18 call19 m27 self28 call29 it31 idx32 item34 idx35 m38 self39 call40 m44 self45 call46 a49 res50 it52 idx53 g56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_clear_code k_6 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CFG" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.binaryOp ctx 26 (g1) (.str "delay") (rt2) = .ok res3 rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_delayvalue" (res3) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_CFG" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.binaryOp ctx 26 (g6) (.str "colormode") (rt7) = .ok res8 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_colormode" (res8) (rt9) = .ok () rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "all"]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_createimage" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [.str ""]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpic" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpicname" (.str "nopic") (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (Val.int 1) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_updatecounter" (Val.int 0) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_turtles" (.ref (rt24).heap.size) ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) = .ok () rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "bgcolor" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "white"]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e c, (getIterStack e c (k_7) : RM (List Val)) (rt30) = .ok [it31, idx32] rt33) →
    (∀ e, (virtualNext e (it31) (idx32) : RM (Option (Val × Val))) (rt33) = .ok (some (item34, idx35)) rt36) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "onclick" (rt36) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [.none, item34]) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    ((rt41).pendingExc = .null) →
    (∀ e, (virtualNext e (it31) (idx35) : RM (Option (Val × Val))) (rt41) = .ok none rt42) →
    (∀ ctx, om.getMethod ctx (arg0) "onkeypress" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [.none]) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_keys" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.binaryOp ctx 26 (a49) (k_6) (rt48) = .ok res50 rt51) →
    (∀ e c, (getIterStack e c (res50) : RM (List Val)) (rt51) = .ok [it52, idx53] rt54) →
    (∀ e, (virtualNext e (it52) (idx53) : RM (Option (Val × Val))) (rt54) = .ok none rt55) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt55 → loadGlobal e "Turtle" r = .ok g56 { r with rt := rt57 }) →
    (∀ ctx, om.setAttr ctx (g56) "_pen" (.none) (rt57) = .ok () rt58) →
    ∀ fuel : Nat, evalFrame P om (fuel + 70) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt11 rt15 rt16 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt30 rt33 rt34 rt35 rt39 rt40 rt43 rt46 rt49 rt50 rt54 rt55 rt59 rt60 rt62 rt63 : Rt) (k_6 k_7 g1 res3 arg0 g6 res8 m12 self13 call14 m17 self18 call19 m27 self28 call29 it31 idx32 m36 self37 call38 a41 res42 it44 idx45 item47 idx48 m51 self52 call53 m56 self57 call58 g61 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_clear_code k_6 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CFG" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.binaryOp ctx 26 (g1) (.str "delay") (rt2) = .ok res3 rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_delayvalue" (res3) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_CFG" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.binaryOp ctx 26 (g6) (.str "colormode") (rt7) = .ok res8 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_colormode" (res8) (rt9) = .ok () rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "all"]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_createimage" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [.str ""]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpic" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpicname" (.str "nopic") (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (Val.int 1) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_updatecounter" (Val.int 0) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_turtles" (.ref (rt24).heap.size) ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) = .ok () rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "bgcolor" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "white"]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e c, (getIterStack e c (k_7) : RM (List Val)) (rt30) = .ok [it31, idx32] rt33) →
    (∀ e, (virtualNext e (it31) (idx32) : RM (Option (Val × Val))) (rt33) = .ok none rt34) →
    (∀ ctx, om.getMethod ctx (arg0) "onkeypress" (rt34) = .ok (m36, self37) rt35) →
    (methodParts (m36) (rt35) = .ok none (rt35)) →
    (isFunction (m36) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [.none]) [] (rt35) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_keys" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.binaryOp ctx 26 (a41) (k_6) (rt40) = .ok res42 rt43) →
    (∀ e c, (getIterStack e c (res42) : RM (List Val)) (rt43) = .ok [it44, idx45] rt46) →
    (∀ e, (virtualNext e (it44) (idx45) : RM (Option (Val × Val))) (rt46) = .ok (some (item47, idx48)) rt49) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "onkey" (rt49) = .ok (m51, self52) rt50) →
    (methodParts (m51) (rt50) = .ok none (rt50)) →
    (isFunction (m51) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (m51) (withSelf (self52) [.none, item47]) [] (rt50) = .ok call53 rt54) →
    (rt54.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "onkeypress" (rt54) = .ok (m56, self57) rt55) →
    (methodParts (m56) (rt55) = .ok none (rt55)) →
    (isFunction (m56) (rt55) = .ok false (rt55)) →
    (∀ ctx, om.call ctx (m56) (withSelf (self57) [.none, item47]) [] (rt55) = .ok call58 rt59) →
    (rt59.pendingExc = .null) →
    ((rt59).pendingExc = .null) →
    (∀ e, (virtualNext e (it44) (idx48) : RM (Option (Val × Val))) (rt59) = .ok none rt60) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt60 → loadGlobal e "Turtle" r = .ok g61 { r with rt := rt62 }) →
    (∀ ctx, om.setAttr ctx (g61) "_pen" (.none) (rt62) = .ok () rt63) →
    ∀ fuel : Nat, evalFrame P om (fuel + 76) f none rt = .ok (.none) { rt63 with pyRecursionRemaining := (rt63).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt11 rt15 rt16 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt30 rt33 rt36 rt37 rt41 rt42 rt43 rt47 rt48 rt51 rt54 rt57 rt58 rt62 rt63 rt67 rt68 rt70 rt71 : Rt) (k_6 k_7 g1 res3 arg0 g6 res8 m12 self13 call14 m17 self18 call19 m27 self28 call29 it31 idx32 item34 idx35 m38 self39 call40 m44 self45 call46 a49 res50 it52 idx53 item55 idx56 m59 self60 call61 m64 self65 call66 g69 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_clear_code k_6 k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_CFG" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.binaryOp ctx 26 (g1) (.str "delay") (rt2) = .ok res3 rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_delayvalue" (res3) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_CFG" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.binaryOp ctx 26 (g6) (.str "colormode") (rt7) = .ok res8 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_colormode" (res8) (rt9) = .ok () rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "_delete" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [.str "all"]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_createimage" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [.str ""]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpic" (call19) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "_bgpicname" (.str "nopic") (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (Val.int 1) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "_updatecounter" (Val.int 0) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "_turtles" (.ref (rt24).heap.size) ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) = .ok () rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "bgcolor" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "white"]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ e c, (getIterStack e c (k_7) : RM (List Val)) (rt30) = .ok [it31, idx32] rt33) →
    (∀ e, (virtualNext e (it31) (idx32) : RM (Option (Val × Val))) (rt33) = .ok (some (item34, idx35)) rt36) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "onclick" (rt36) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [.none, item34]) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    ((rt41).pendingExc = .null) →
    (∀ e, (virtualNext e (it31) (idx35) : RM (Option (Val × Val))) (rt41) = .ok none rt42) →
    (∀ ctx, om.getMethod ctx (arg0) "onkeypress" (rt42) = .ok (m44, self45) rt43) →
    (methodParts (m44) (rt43) = .ok none (rt43)) →
    (isFunction (m44) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [.none]) [] (rt43) = .ok call46 rt47) →
    (rt47.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_keys" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.binaryOp ctx 26 (a49) (k_6) (rt48) = .ok res50 rt51) →
    (∀ e c, (getIterStack e c (res50) : RM (List Val)) (rt51) = .ok [it52, idx53] rt54) →
    (∀ e, (virtualNext e (it52) (idx53) : RM (Option (Val × Val))) (rt54) = .ok (some (item55, idx56)) rt57) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "onkey" (rt57) = .ok (m59, self60) rt58) →
    (methodParts (m59) (rt58) = .ok none (rt58)) →
    (isFunction (m59) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m59) (withSelf (self60) [.none, item55]) [] (rt58) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "onkeypress" (rt62) = .ok (m64, self65) rt63) →
    (methodParts (m64) (rt63) = .ok none (rt63)) →
    (isFunction (m64) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (m64) (withSelf (self65) [.none, item55]) [] (rt63) = .ok call66 rt67) →
    (rt67.pendingExc = .null) →
    ((rt67).pendingExc = .null) →
    (∀ e, (virtualNext e (it52) (idx56) : RM (Option (Val × Val))) (rt67) = .ok none rt68) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt68 → loadGlobal e "Turtle" r = .ok g69 { r with rt := rt70 }) →
    (∀ ctx, om.setAttr ctx (g69) "_pen" (.none) (rt70) = .ok () rt71) →
    ∀ fuel : Nat, evalFrame P om (fuel + 85) f none rt = .ok (.none) { rt71 with pyRecursionRemaining := (rt71).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreen_clear_wp : w17bm_Lib_turtle_py_TurtleScreen_clear_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreen_clear_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreen_mode_code (k_3 : Val) (k_4 : Val) : Code :=
{
  name := "mode"
  qualname := "TurtleScreen.mode"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Set the turtle mode and perform a reset.\n\nmode is one of the strings \"standard\", \"logo\" or \"world\". If mode\nis not given, return the current mode.\n\nMode \"standard\" is compatible with the old turtle module. Mode\n\"logo\" is compatible with most Logo turtle graphics. Mode \"world\"\nuses user-defined world coordinates, see setworldcoordinates(). In\nthis mode, angles appear distorted if the x and y units are not of\nequal length.\n\n     Mode      Initial turtle heading     positive angles\n ------------|-------------------------|-------------------\n  \"standard\"    to the right (east)       counterclockwise\n    \"logo\"        upward    (north)         clockwise\n\nArgument:\n    mode -- a string or None\n\nExample (for a TurtleScreen instance named screen):\n    >>> screen.mode(\"logo\")  # resets turtle heading to north\n    >>> screen.mode()\n    'logo'\n", .str "No turtle-graphics-mode %s", .float (UInt64.ofNat 4607182418800017408), k_3, k_4]
  names := #["_mode", "lower", "TurtleGraphicsError", "_setscrollregion", "canvwidth", "canvheight", "xscale", "yscale", "reset"]
  localsplusnames := #["self", "mode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 4 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 105 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NEGATIVE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COPY, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreen_mode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_4 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_mode_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_mode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_3 k_4 arg1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_mode_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_mode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (a2) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_3 k_4 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_mode_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 19 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt11 rt13 rt15 : Rt) (k_3 k_4 arg1 m2 self3 call4 g8 res10 call12 ev14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_mode_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_3) (call4) (rt5) = .ok false rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "TurtleGraphicsError" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.binaryOp ctx 6 (.str "No turtle-graphics-mode %s") (call4) (rt9) = .ok res10 rt11) →
    (methodParts (g8) (rt11) = .ok none (rt11)) →
    (isFunction (g8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [res10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call12) (Val.null) (rt13) = .error (.exc ev14) rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev14)) (excFinalRt P { f with instrPtr := 58 } (ev14) (rt15))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt11 rt14 rt17 rt19 rt20 rt23 rt25 rt26 rt29 rt30 rt33 rt35 rt36 rt37 rt38 rt42 : Rt) (k_3 k_4 arg1 m2 self3 call4 arg0 m12 self13 a15 neg16 res18 a21 neg22 res24 a27 res28 a31 res32 call34 m39 self40 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_mode_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_3) (call4) (rt5) = .ok true rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "_mode" (call4) (rt7) = .ok () rt8) →
    (∀ ctx, om.contains ctx (k_4) (call4) (rt8) = .ok true rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "_setscrollregion" (rt10) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt11) = .ok a15 rt14) →
    (∀ ctx, om.negative ctx (a15) (rt14) = .ok neg16 rt17) →
    (∀ ctx, om.binaryOp ctx 2 (neg16) (Val.int 2) (rt17) = .ok res18 rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.negative ctx (a21) (rt20) = .ok neg22 rt23) →
    (∀ ctx, om.binaryOp ctx 2 (neg22) (Val.int 2) (rt23) = .ok res24 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "canvwidth" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.binaryOp ctx 2 (a27) (Val.int 2) (rt26) = .ok res28 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "canvheight" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.binaryOp ctx 2 (a31) (Val.int 2) (rt30) = .ok res32 rt33) →
    (methodParts (m12) (rt33) = .ok none (rt33)) →
    (isFunction (m12) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [res18, res24, res28, res32]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "xscale" (.float (UInt64.ofNat 4607182418800017408)) (rt35) = .ok () rt36) →
    (∀ ctx, om.setAttr ctx (arg0) "yscale" (.float (UInt64.ofNat 4607182418800017408)) (rt36) = .ok () rt37) →
    (∀ ctx, om.getMethod ctx (arg0) "reset" (rt37) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) []) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (.none) { rt42 with pyRecursionRemaining := (rt42).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt11 rt15 : Rt) (k_3 k_4 arg1 m2 self3 call4 arg0 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_mode_code k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_3) (call4) (rt5) = .ok true rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "_mode" (call4) (rt7) = .ok () rt8) →
    (∀ ctx, om.contains ctx (k_4) (call4) (rt8) = .ok false rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "reset" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreen_mode_wp : w17bm_Lib_turtle_py_TurtleScreen_mode_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreen_mode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreen_register_shape_code : Code :=
{
  name := "register_shape"
  qualname := "TurtleScreen.register_shape"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Add a turtle shape to the TurtleScreen's shape list.\n\nAliases: register_shape | addshape\n\nIt can be called in four different ways:\n\n(1) name is the name of an image file (PNG, GIF, PGM, and PPM) and\n    shape is None. Install the corresponding image shape.\n(2) name is an arbitrary string and shape is the name of an image\n    file (PNG, GIF, PGM, and PPM). Install the corresponding image\n    shape.\n(3) name is an arbitrary string and shape is a tuple of pairs of\n    coordinates. Install the corresponding polygon shape.\n(4) name is an arbitrary string and shape is a (compound) Shape\n    object. Install the corresponding compound shape.\n\nImage shapes do not rotate when turning the turtle, so they do not\ndisplay the heading of the turtle. To use a registered shape, call\nshape() with its name.\n\nArguments:\n    name -- a string\n    shape -- a string, a tuple of pairs of numbers, a Shape object\n             or None\n\nExample (for a TurtleScreen instance named screen):\n    >>> screen.register_shape(\"turtle.gif\")\n    >>> screen.register_shape(\"turtle\", \"turtle.gif\")\n    >>> screen.register_shape(\"triangle\", ((5,-3), (0,5), (-5,-3)))\n", .str "image", .str "polygon"]
  names := #["Shape", "_image", "isinstance", "str", "tuple", "_shapes"]
  localsplusnames := #["self", "name", "shape"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 84 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 34 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreen_register_shape_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_register_shape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Shape" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 : Rt) (arg2 g1 arg0 m4 self5 arg1 call6 call8 a11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_register_shape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Shape" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "_image" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "image", call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_shapes" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setItem ctx (a11) (arg1) (call8) (rt10) = .ok () rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_register_shape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 34 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt20 : Rt) (arg2 g1 g3 call5 g9 arg0 m12 self13 call14 call16 a19 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_register_shape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "Shape" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getMethod ctx (arg0) "_image" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg2]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (methodParts (g9) (rt15) = .ok none (rt15)) →
    (isFunction (g9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str "image", call14]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_shapes" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.setItem ctx (a19) (arg1) (call16) (rt18) = .ok () rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt23 : Rt) (arg2 g1 g3 call5 g9 g11 call13 g17 call19 arg0 a22 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_register_shape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "tuple" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "Shape" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [.str "polygon", arg2]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_shapes" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.setItem ctx (a22) (arg1) (call19) (rt21) = .ok () rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt19 : Rt) (arg2 g1 g3 call5 g9 g11 call13 arg0 a18 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_register_shape_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "tuple" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg2, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_shapes" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.setItem ctx (a18) (arg1) (arg2) (rt17) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreen_register_shape_wp : w17bm_Lib_turtle_py_TurtleScreen_register_shape_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreen_register_shape_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreen__color_code (k_1 : Val) (k_3 : Val) (k_4 : Val) : Code :=
{
  name := "_color"
  qualname := "TurtleScreen._color"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 1
  nfreevars := 0
  stacksize := 10
  consts := #[.str "#", k_1, .str "bad colorstring: %s", k_3, k_4]
  names := #["startswith", "len", "int", "TurtleGraphicsError", "tuple"]
  localsplusnames := #["self", "cstr", "i", "cl", "h"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 7 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_AND_CLEAR, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_SLICE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 16 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 83 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 4 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_SMALL_INT, arg := 16 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 16 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 18 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 2 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RERAISE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 4 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[175, 32, 67, 22, 4, 193, 44, 36, 67, 27, 4]
}

def w17bm_Lib_turtle_py_TurtleScreen__color_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_3 k_4 arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen__color_code k_1 k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "startswith" ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (k_1 k_3 k_4 arg0 arg1 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen__color_code k_1 k_3 k_4) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "startswith" ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "#"]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call4) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (arg1) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreen__color_wp : w17bm_Lib_turtle_py_TurtleScreen__color_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreen__color_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreen_no_animation_code : Code :=
{
  name := "helper"
  qualname := "TurtleScreen.no_animation"
  flags := 31
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.none]
  names := #["_GeneratorContextManager"]
  localsplusnames := #["args", "kwds", "func"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreen_no_animation_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_no_animation_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_GeneratorContextManager" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 : Rt) (cf2 g3 dv5 arg0 arg1 call7 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_no_animation_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_GeneratorContextManager" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [dv5, arg0, arg1]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreen_no_animation_wp : w17bm_Lib_turtle_py_TurtleScreen_no_animation_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreen_no_animation_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreen_update_code : Code :=
{
  name := "update"
  qualname := "TurtleScreen.update"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Perform a TurtleScreen update."]
  names := #["_tracing", "turtles", "_update_data", "_drawturtle", "_update"]
  localsplusnames := #["self", "tracing", "t"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreen_update_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_update_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_tracing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt8 rt11 rt12 rt13 rt14 rt18 : Rt) (arg0 a2 m5 self6 call7 it9 idx10 m15 self16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_update_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_tracing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (.bool true) (rt1) = .ok () rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "turtles" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (a2) (rt12) = .ok () rt13) →
    (∀ ctx, om.getMethod ctx (arg0) "_update" (rt13) = .ok (m15, self16) rt14) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) []) [] (rt14) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt8 rt11 rt14 rt15 rt19 rt20 rt24 rt25 rt26 rt27 rt31 : Rt) (arg0 a2 m5 self6 call7 it9 idx10 item12 idx13 m16 self17 call18 m21 self22 call23 m28 self29 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_update_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_tracing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (1 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (.bool true) (rt1) = .ok () rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "turtles" (rt3) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) []) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item12) "_update_data" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (item12) "_drawturtle" (rt19) = .ok (m21, self22) rt20) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) []) [] (rt20) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ((rt24).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt24) = .ok none rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "_tracing" (a2) (rt25) = .ok () rt26) →
    (∀ ctx, om.getMethod ctx (arg0) "_update" (rt26) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) []) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TurtleScreen_update_wp : w17bm_Lib_turtle_py_TurtleScreen_update_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreen_update_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TurtleScreen_save_code (k_7 : Val) : Code :=
{
  name := "save"
  qualname := "TurtleScreen.save"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Save the drawing as a PostScript file\n\nArguments:\nfilename -- a string, the path of the created file.\n            Must end with '.ps' or '.eps'.\n\nOptional arguments:\noverwrite -- boolean, if true, then existing files will be overwritten\n\nExample (for a TurtleScreen instance named screen):\n>>> screen.save('my_drawing.eps')\n", .str "The directory '", .str "' does not exist. Cannot save to it.", .str "The file '", .str "' already exists. To overwrite it use the 'overwrite=True' argument of the save function.", .str "Unknown file extension: '", .str "', must be one of {'.ps', '.eps'}", k_7]
  names := #["Path", "parent", "exists", "FileNotFoundError", "FileExistsError", "suffix", "ValueError", "cv", "postscript", "write_text"]
  localsplusnames := #["self", "filename", "overwrite", "ext", "postscript"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_CONST, arg := 7 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .BUILD_STRING, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TurtleScreen_save_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_7 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_save_code k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Path" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt19 rt21 rt23 : Rt) (k_7 g1 arg1 call3 a6 m8 self9 call10 g14 a17 fmt18 call20 ev22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_save_code k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "parent" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "exists" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok false rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "FileNotFoundError" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (call3) "parent" (rt15) = .ok a17 rt16) →
    (∀ sv, (a17) ≠ .str sv) →
    (∀ ctx, om.format ctx (a17) .null (rt16) = .ok fmt18 rt19) →
    (methodParts (g14) (rt19) = .ok none (rt19)) →
    (isFunction (g14) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [.str (String.join (([Val.str "The directory '", fmt18, Val.str "' does not exist. Cannot save to it."] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call20) (Val.null) (rt21) = .error (.exc ev22) rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .error (.exc (ev22)) (excFinalRt P { f with instrPtr := 69 } (ev22) (rt23))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt19 rt20 rt22 rt26 rt27 rt31 : Rt) (k_7 g1 arg1 call3 a6 m8 self9 call10 arg2 a17 arg0 a21 m23 self24 call25 m28 self29 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_save_code k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "parent" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "exists" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.isTrue ctx (arg2) (rt13) = .ok true rt15) →
    (∀ ctx, om.getAttr ctx (call3) "suffix" (rt15) = .ok a17 rt16) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_7) (a17) (rt16) = .ok true rt19) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt19) = .ok a21 rt20) →
    (∀ ctx, om.getMethod ctx (a21) "postscript" (rt20) = .ok (m23, self24) rt22) →
    (methodParts (m23) (rt22) = .ok none (rt22)) →
    (isFunction (m23) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) []) [] (rt22) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call3) "write_text" (rt26) = .ok (m28, self29) rt27) →
    (methodParts (m28) (rt27) = .ok none (rt27)) →
    (isFunction (m28) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [call25]) [] (rt27) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt19 rt21 rt23 rt25 rt27 : Rt) (k_7 g1 arg1 call3 a6 m8 self9 call10 arg2 a17 g20 fmt22 call24 ev26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_save_code k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "parent" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "exists" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.isTrue ctx (arg2) (rt13) = .ok true rt15) →
    (∀ ctx, om.getAttr ctx (call3) "suffix" (rt15) = .ok a17 rt16) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_7) (a17) (rt16) = .ok false rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "ValueError" r = .ok g20 { r with rt := rt21 }) →
    (∀ sv, (a17) ≠ .str sv) →
    (∀ ctx, om.format ctx (a17) .null (rt21) = .ok fmt22 rt23) →
    (methodParts (g20) (rt23) = .ok none (rt23)) →
    (isFunction (g20) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [.str (String.join (([Val.str "Unknown file extension: '", fmt22, Val.str "', must be one of {'.ps', '.eps'}"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call24) (Val.null) (rt25) = .error (.exc ev26) rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .error (.exc (ev26)) (excFinalRt P { f with instrPtr := 148 } (ev26) (rt27))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt20 rt22 rt24 rt26 rt28 rt30 : Rt) (k_7 g1 arg1 call3 a6 m8 self9 call10 arg2 m17 self18 call19 g23 fmt25 call27 ev29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_save_code k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "parent" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "exists" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.isTrue ctx (arg2) (rt13) = .ok false rt15) →
    (∀ ctx, om.getMethod ctx (call3) "exists" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "FileExistsError" r = .ok g23 { r with rt := rt24 }) →
    (∀ sv, (call3) ≠ .str sv) →
    (∀ ctx, om.format ctx (call3) .null (rt24) = .ok fmt25 rt26) →
    (methodParts (g23) (rt26) = .ok none (rt26)) →
    (isFunction (g23) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [.str (String.join (([Val.str "The file '", fmt25, Val.str "' already exists. To overwrite it use the 'overwrite=True' argument of the save function."] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call27) (Val.null) (rt28) = .error (.exc ev29) rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .error (.exc (ev29)) (excFinalRt P { f with instrPtr := 114 } (ev29) (rt30))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt20 rt22 rt23 rt26 rt27 rt29 rt33 rt34 rt38 : Rt) (k_7 g1 arg1 call3 a6 m8 self9 call10 arg2 m17 self18 call19 a24 arg0 a28 m30 self31 call32 m35 self36 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_save_code k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "parent" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "exists" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.isTrue ctx (arg2) (rt13) = .ok false rt15) →
    (∀ ctx, om.getMethod ctx (call3) "exists" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ ctx, om.getAttr ctx (call3) "suffix" (rt22) = .ok a24 rt23) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_7) (a24) (rt23) = .ok true rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "cv" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "postscript" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call3) "write_text" (rt33) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [call32]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt15 rt16 rt20 rt22 rt23 rt26 rt28 rt30 rt32 rt34 : Rt) (k_7 g1 arg1 call3 a6 m8 self9 call10 arg2 m17 self18 call19 a24 g27 fmt29 call31 ev33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TurtleScreen_save_code k_7) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Path" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "parent" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "exists" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    (∀ ctx, om.isTrue ctx (arg2) (rt13) = .ok false rt15) →
    (∀ ctx, om.getMethod ctx (call3) "exists" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ ctx, om.getAttr ctx (call3) "suffix" (rt22) = .ok a24 rt23) →
    (3 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_7) (a24) (rt23) = .ok false rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "ValueError" r = .ok g27 { r with rt := rt28 }) →
    (∀ sv, (a24) ≠ .str sv) →
    (∀ ctx, om.format ctx (a24) .null (rt28) = .ok fmt29 rt30) →
    (methodParts (g27) (rt30) = .ok none (rt30)) →
    (isFunction (g27) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [.str (String.join (([Val.str "Unknown file extension: '", fmt29, Val.str "', must be one of {'.ps', '.eps'}"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call31) (Val.null) (rt32) = .error (.exc ev33) rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .error (.exc (ev33)) (excFinalRt P { f with instrPtr := 148 } (ev33) (rt34)))

theorem w17bm_Lib_turtle_py_TurtleScreen_save_wp : w17bm_Lib_turtle_py_TurtleScreen_save_spec := by
  unfold w17bm_Lib_turtle_py_TurtleScreen_save_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_code : Code :=
{
  name := "_setDegreesPerAU"
  qualname := "TNavigator._setDegreesPerAU"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Helper function for degrees() and radians().", .int (360), .str "standard", .float (UInt64.ofNat 4616189618054758400)]
  names := #["_fullcircle", "_degreesPerAU", "_mode", "_angleOffset"]
  localsplusnames := #["self", "fullcircle"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_fullcircle" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_wp : w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_spec := by
  unfold w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_spec
  intros
  bytecode_wp


def w17bm_Lib_turtle_py_TNavigator__undo_sequence_code : Code :=
{
  name := "helper"
  qualname := "TNavigator._undo_sequence"
  flags := 31
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.none]
  names := #["_GeneratorContextManager"]
  localsplusnames := #["args", "kwds", "func"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TNavigator__undo_sequence_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator__undo_sequence_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_GeneratorContextManager" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 : Rt) (cf2 g3 dv5 arg0 arg1 call7 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator__undo_sequence_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_GeneratorContextManager" r = .ok g3 { r with rt := rt4 }) →
    (cellGet (cf2) (rt4) = .ok dv5 rt6) →
    (dv5 ≠ .null) →
    (methodParts (g3) (rt6) = .ok none (rt6)) →
    (isFunction (g3) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [dv5, arg0, arg1]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (call7) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TNavigator__undo_sequence_wp : w17bm_Lib_turtle_py_TNavigator__undo_sequence_spec := by
  unfold w17bm_Lib_turtle_py_TNavigator__undo_sequence_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TNavigator_distance_code : Code :=
{
  name := "distance"
  qualname := "TNavigator.distance"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return the distance from the turtle to (x,y) in turtle step units.\n\nIf y is None, x must be a pair of coordinates, a Vec2D, for example\nas returned by pos(), or another turtle.\n\nArguments:\n    x -- a number or a pair/vector of numbers or a turtle instance\n    y -- a number if x is a number, else None\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.home()\n    >>> turtle.distance(30,40)\n    50.0\n    >>> turtle.distance((30,40))\n    50.0\n    >>> joe = Turtle()\n    >>> joe.forward(77)\n    >>> turtle.distance(joe)\n    77.0\n"]
  names := #["Vec2D", "isinstance", "tuple", "TNavigator", "_position", "abs"]
  localsplusnames := #["self", "x", "y", "pos"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 67 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .JUMP_FORWARD, arg := 34 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_CHECK, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TNavigator_distance_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 17 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Vec2D" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 6 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 : Rt) (arg2 g1 arg1 g3 call5 g9 arg0 a12 res13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Vec2D" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "abs" r = .ok g9 { r with rt := rt10 }) →
    ((arg1 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.binaryOp ctx 10 (arg1) (a12) (rt11) = .ok res13 rt14) →
    (methodParts (g9) (rt14) = .ok none (rt14)) →
    (isFunction (g9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt20 : Rt) (arg2 g1 arg1 call3 g5 g7 call9 g13 arg0 a16 res17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Vec2D" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "Vec2D" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g5) (rt8) = .ok none (rt8)) →
    (isFunction (g5) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "abs" r = .ok g13 { r with rt := rt14 }) →
    ((arg1 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt14) = .ok a16 rt15) →
    (∀ ctx, om.binaryOp ctx 10 (arg1) (a16) (rt15) = .ok res17 rt18) →
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt23 rt26 rt28 : Rt) (arg2 g1 arg1 g3 call5 g9 g11 call13 g17 callex19 g21 arg0 a24 res25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Vec2D" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "tuple" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "Vec2D" r = .ok g17 { r with rt := rt18 }) →
    ((isExactTuple (arg1) : RM Bool) (rt18) = .ok true (rt18)) →
    ((isFunction (g17) : RM Bool) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.callDict ctx (g17) (arg1) (.null) (rt18) = .ok callex19 rt20) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "abs" r = .ok g21 { r with rt := rt22 }) →
    ((callex19 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.binaryOp ctx 10 (callex19) (a24) (rt23) = .ok res25 rt26) →
    (methodParts (g21) (rt26) = .ok none (rt26)) →
    (isFunction (g21) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [res25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt27 rt30 rt32 : Rt) (arg2 g1 arg1 call3 g5 g7 call9 g13 g15 call17 g21 callex23 g25 arg0 a28 res29 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Vec2D" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "Vec2D" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g5) (rt8) = .ok none (rt8)) →
    (isFunction (g5) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "isinstance" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "tuple" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg1, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "Vec2D" r = .ok g21 { r with rt := rt22 }) →
    ((isExactTuple (arg1) : RM Bool) (rt22) = .ok true (rt22)) →
    ((isFunction (g21) : RM Bool) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.callDict ctx (g21) (arg1) (.null) (rt22) = .ok callex23 rt24) →
    (rt24.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "abs" r = .ok g25 { r with rt := rt26 }) →
    ((callex23 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.binaryOp ctx 10 (callex23) (a28) (rt27) = .ok res29 rt30) →
    (methodParts (g25) (rt30) = .ok none (rt30)) →
    (isFunction (g25) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [res29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt25 rt28 rt29 rt32 rt34 : Rt) (arg2 g1 arg1 g3 call5 g9 g11 call13 g17 g19 call21 a26 g27 arg0 a30 res31 call33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Vec2D" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "tuple" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "isinstance" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "TNavigator" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, g19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg1) "_position" (rt24) = .ok a26 rt25) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "abs" r = .ok g27 { r with rt := rt28 }) →
    ((a26 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.binaryOp ctx 10 (a26) (a30) (rt29) = .ok res31 rt32) →
    (methodParts (g27) (rt32) = .ok none (rt32)) →
    (isFunction (g27) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [res31]) [] (rt32) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call33) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt27 rt30 rt32 : Rt) (arg2 g1 arg1 g3 call5 g9 g11 call13 g17 g19 call21 g25 arg3 arg0 a28 res29 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "Vec2D" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "tuple" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "isinstance" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "TNavigator" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, g19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "abs" r = .ok g25 { r with rt := rt26 }) →
    ((arg3 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.binaryOp ctx 10 (arg3) (a28) (rt27) = .ok res29 rt30) →
    (methodParts (g25) (rt30) = .ok none (rt30)) →
    (isFunction (g25) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [res29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt33 rt36 rt38 : Rt) (arg2 g1 arg1 call3 g5 g7 call9 g13 g15 call17 g21 g23 call25 a30 g31 arg0 a34 res35 call37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Vec2D" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "Vec2D" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g5) (rt8) = .ok none (rt8)) →
    (isFunction (g5) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "isinstance" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "tuple" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg1, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "isinstance" r = .ok g21 { r with rt := rt22 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "TNavigator" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g21) (rt24) = .ok none (rt24)) →
    (isFunction (g21) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg1, g23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok true rt28) →
    (∀ ctx, om.getAttr ctx (arg1) "_position" (rt28) = .ok a30 rt29) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "abs" r = .ok g31 { r with rt := rt32 }) →
    ((a30 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.binaryOp ctx 10 (a30) (a34) (rt33) = .ok res35 rt36) →
    (methodParts (g31) (rt36) = .ok none (rt36)) →
    (isFunction (g31) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (g31) (withSelf (.null) [res35]) [] (rt36) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (call37) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt34 rt36 : Rt) (arg2 g1 arg1 call3 g5 g7 call9 g13 g15 call17 g21 g23 call25 g29 arg0 a32 res33 call35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_distance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (arg2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Vec2D" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "isinstance" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "Vec2D" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g5) (rt8) = .ok none (rt8)) →
    (isFunction (g5) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg1, g7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "isinstance" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "tuple" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg1, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "isinstance" r = .ok g21 { r with rt := rt22 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "TNavigator" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g21) (rt24) = .ok none (rt24)) →
    (isFunction (g21) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg1, g23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok false rt28) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "abs" r = .ok g29 { r with rt := rt30 }) →
    ((call3 == .null) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_position" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.binaryOp ctx 10 (call3) (a32) (rt31) = .ok res33 rt34) →
    (methodParts (g29) (rt34) = .ok none (rt34)) →
    (isFunction (g29) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (g29) (withSelf (.null) [res33]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (call35) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TNavigator_distance_wp : w17bm_Lib_turtle_py_TNavigator_distance_spec := by
  unfold w17bm_Lib_turtle_py_TNavigator_distance_spec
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


def w17bm_Lib_turtle_py_TNavigator_heading_code : Code :=
{
  name := "heading"
  qualname := "TNavigator.heading"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Return the turtle's current heading.\n\nThe value depends on the turtle mode, see mode().\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.home()\n    >>> turtle.left(67)\n    >>> turtle.heading()\n    67.0\n", .float (UInt64.ofNat 4645040803167600640)]
  names := #["_orient", "round", "math", "degrees", "atan2", "_degreesPerAU", "_angleOffset", "_angleOrient", "_fullcircle"]
  localsplusnames := #["self", "x", "y", "result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 18 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 10 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TNavigator_heading_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_orient" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt13 rt14 rt17 rt19 rt21 rt23 rt24 rt27 rt28 rt30 rt33 rt35 rt36 rt39 : Rt) (arg0 a2 u3 u4 g6 g8 a11 g12 a15 call16 call18 call20 res22 a25 res26 a29 a31 res32 res34 a37 res38 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TNavigator_heading_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_orient" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, (unpackIterable om ctx (a2) 2 none : RM (List Val)) (rt1) = .ok [u3, u4] rt5) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "round" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "math" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "degrees" (rt9) = .ok a11 rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "math" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (g12) "atan2" (rt13) = .ok a15 rt14) →
    (methodParts (a15) (rt14) = .ok none (rt14)) →
    (isFunction (a15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (a15) (withSelf (.null) [u4, u3]) [] (rt14) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (a11) (rt17) = .ok none (rt17)) →
    (isFunction (a11) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [call16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (methodParts (g6) (rt19) = .ok none (rt19)) →
    (isFunction (g6) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [call18, Val.int 10]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (call20) (.float (UInt64.ofNat 4645040803167600640)) (rt21) = .ok res22 rt23) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_degreesPerAU" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.binaryOp ctx 24 (res22) (a25) (rt24) = .ok res26 rt27) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_angleOffset" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "_angleOrient" (rt28) = .ok a31 rt30) →
    (∀ ctx, om.binaryOp ctx 5 (a31) (res26) (rt30) = .ok res32 rt33) →
    (∀ ctx, om.binaryOp ctx 0 (a29) (res32) (rt33) = .ok res34 rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "_fullcircle" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.binaryOp ctx 6 (res34) (a37) (rt36) = .ok res38 rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (res38) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TNavigator_heading_wp : w17bm_Lib_turtle_py_TNavigator_heading_spec := by
  unfold w17bm_Lib_turtle_py_TNavigator_heading_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen__reset_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "_reset"
  qualname := "TPen._reset"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (1), .float (UInt64.ofNat 0), k_2, k_3]
  names := #["_pensize", "_shown", "_pencolor", "_fillcolor", "_drawing", "_speed", "_stretchfactor", "_shearfactor", "_tilt", "_shapetrafo", "_outlinewidth"]
  localsplusnames := #["self", "pencolor", "fillcolor"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen__reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen__reset_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "_pensize" (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt5 rt6 rt7 rt8 rt9 rt10 rt11 : Rt) (k_2 k_3 arg0 arg1 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen__reset_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "_pensize" (Val.int 1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_shown" (.bool true) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_pencolor" (arg1) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "_fillcolor" (arg2) (rt3) = .ok () rt4) →
    (∀ ctx, om.setAttr ctx (arg0) "_drawing" (.bool true) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "_speed" (Val.int 3) (rt5) = .ok () rt6) →
    (∀ ctx, om.setAttr ctx (arg0) "_stretchfactor" (k_2) (rt6) = .ok () rt7) →
    (∀ ctx, om.setAttr ctx (arg0) "_shearfactor" (.float (UInt64.ofNat 0)) (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_tilt" (.float (UInt64.ofNat 0)) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "_shapetrafo" (k_3) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_outlinewidth" (Val.int 1) (rt10) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen__reset_wp : w17bm_Lib_turtle_py_TPen__reset_spec := by
  unfold w17bm_Lib_turtle_py_TPen__reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen_resizemode_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "resizemode"
  qualname := "TPen.resizemode"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Set the resizemode to \"auto\", \"user\" or \"noresize\".\n\nIf rmode is not given, return the current resizemode. The\ndifferent resizemodes have the following effects:\n\n  - \"auto\": the turtle is resized according to the value of\n    pensize().\n  - \"user\": the turtle is resized according to the stretch factors\n    and outline width, which are set by shapesize().\n  - \"noresize\": the turtle is not resized.\n\nresizemode(\"user\") is called by shapesize() when used with\narguments.\n\nArgument:\n    rmode -- a string or None\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.resizemode()\n    'noresize'\n    >>> turtle.resizemode(\"auto\")\n    >>> turtle.resizemode()\n    'auto'\n", k_1, k_2]
  names := #["_resizemode", "lower", "pen"]
  localsplusnames := #["self", "rmode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen_resizemode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_resizemode_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_resizemode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_1 k_2 arg1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_resizemode_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_resizemode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (a2) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_resizemode_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 19 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt13 : Rt) (k_1 k_2 arg1 m2 self3 call4 arg0 m9 self10 callkw12 : Val) (kw11 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_resizemode_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_2) (call4) (rt5) = .ok true rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "pen" (rt7) = .ok (m9, self10) rt8) →
    (kwNames (k_1) (rt8) = .ok kw11 (rt8)) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [call4]) kw11 (rt8) = .ok callkw12 rt13) →
    (rt13.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 : Rt) (k_1 k_2 arg1 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_resizemode_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg1) "lower" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.contains ctx (k_2) (call4) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen_resizemode_wp : w17bm_Lib_turtle_py_TPen_resizemode_spec := by
  unfold w17bm_Lib_turtle_py_TPen_resizemode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen_pensize_code (k_1 : Val) : Code :=
{
  name := "pensize"
  qualname := "TPen.pensize"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return or set the line thickness.\n\nAliases: pensize | width\n\nIf width is not given, return the current pensize. If resizemode\nis set to \"auto\" and the turtle shape is a polygon, that polygon is\ndrawn with the same line thickness.\n\nArgument:\n    width -- a positive number or None\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.pensize()\n    1\n    >>> turtle.pensize(10)   # from here on lines of width 10 are drawn\n", k_1]
  names := #["_pensize", "pen"]
  localsplusnames := #["self", "width"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen_pensize_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pensize_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_pensize" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (k_1 arg1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pensize_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_pensize" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (a2) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pensize_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "pen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 19 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt6 : Rt) (k_1 arg1 arg0 m2 self3 callkw5 : Val) (kw4 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pensize_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, om.getMethod ctx (arg0) "pen" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (kwNames (k_1) (rt1) = .ok kw4 (rt1)) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1]) kw4 (rt1) = .ok callkw5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen_pensize_wp : w17bm_Lib_turtle_py_TPen_pensize_spec := by
  unfold w17bm_Lib_turtle_py_TPen_pensize_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen_penup_code (k_1 : Val) : Code :=
{
  name := "penup"
  qualname := "TPen.penup"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Lift the pen.\n\nAliases: penup | pu | up\n\nThe turtle does not draw when it moves.\n", k_1]
  names := #["_drawing", "pen"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen_penup_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_penup_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_drawing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt10 : Rt) (k_1 arg0 a2 m6 self7 callkw9 : Val) (kw8 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_penup_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_drawing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "pen" (rt4) = .ok (m6, self7) rt5) →
    (kwNames (k_1) (rt5) = .ok kw8 (rt5)) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.bool false]) kw8 (rt5) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_penup_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_drawing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen_penup_wp : w17bm_Lib_turtle_py_TPen_penup_spec := by
  unfold w17bm_Lib_turtle_py_TPen_penup_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen_pendown_code (k_1 : Val) : Code :=
{
  name := "pendown"
  qualname := "TPen.pendown"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Lower the pen.\n\nAliases: pendown | pd | down\n\nThe turtle draws a line when it moves.\n", k_1]
  names := #["_drawing", "pen"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen_pendown_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pendown_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_drawing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pendown_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_drawing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt10 : Rt) (k_1 arg0 a2 m6 self7 callkw9 : Val) (kw8 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pendown_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_drawing" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "pen" (rt4) = .ok (m6, self7) rt5) →
    (kwNames (k_1) (rt5) = .ok kw8 (rt5)) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [.bool true]) kw8 (rt5) = .ok callkw9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen_pendown_wp : w17bm_Lib_turtle_py_TPen_pendown_spec := by
  unfold w17bm_Lib_turtle_py_TPen_pendown_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen_color_code (k_1 : Val) : Code :=
{
  name := "color"
  qualname := "TPen.color"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Return or set the pencolor and fillcolor.\n\nSeveral input formats are allowed. They use 0 to 3 arguments as follows:\n  - color()\n    Return the current pencolor and the current fillcolor as\n    a pair of color specification strings or tuples as returned\n    by pencolor() and fillcolor().\n  - color(colorstring), color((r,g,b)), color(r,g,b)\n    Inputs as in pencolor(). Set both the pencolor and the\n    fillcolor to the given value.\n  - color(colorstring1, colorstring2), color((r1,g1,b1), (r2,g2,b2))\n    Equivalent to pencolor(colorstring1) and fillcolor(colorstring2)\n    and analogously if the other input format is used.\n\nIf the turtle shape is a polygon, the outline and interior of that\npolygon are drawn with the newly set colors. For more information,\nsee pencolor() and fillcolor().\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.color(\"red\", \"green\")\n    >>> turtle.color()\n    ('red', 'green')\n    >>> colormode(255)\n    >>> turtle.color(\"#285078\", \"#a0c8f0\")\n    >>> turtle.color()\n    ((40.0, 80.0, 120.0), (160.0, 200.0, 240.0))\n", k_1]
  names := #["len", "_colorstr", "pen", "_color", "_pencolor", "_fillcolor"]
  localsplusnames := #["self", "args", "l", "pcolor", "fcolor"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 106 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .JUMP_FORWARD, arg := 22 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .JUMP_FORWARD, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 3 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_CHECK, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_CHECK, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen_color_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_color_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt10 rt13 rt16 : Rt) (k_1 arg1 arg0 m4 self5 a7 call8 m11 self12 a14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_color_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_color" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_pencolor" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_color" (rt9) = .ok (m11, self12) rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "_fillcolor" (rt10) = .ok a14 rt13) →
    (methodParts (m11) (rt13) = .ok none (rt13)) →
    (isFunction (m11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [a14]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.ref (rt16).heap.size) { { rt16 with heap := (rt16).heap.push (.tuple ([call8, call15] : List Val).toArray) } with pyRecursionRemaining := ({ rt16 with heap := (rt16).heap.push (.tuple ([call8, call15] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen_color_wp : w17bm_Lib_turtle_py_TPen_color_spec := by
  unfold w17bm_Lib_turtle_py_TPen_color_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen_pencolor_code (k_1 : Val) : Code :=
{
  name := "pencolor"
  qualname := "TPen.pencolor"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return or set the pencolor.\n\nFour input formats are allowed:\n  - pencolor()\n    Return the current pencolor as color specification string or\n    as a tuple (see example).  May be used as input to another\n    color(), pencolor(), fillcolor() or bgcolor() call.\n  - pencolor(colorstring)\n    Set the pencolor to colorstring, which is a Tk color\n    specification string, such as \"red\", \"yellow\", or \"#33cc8c\".\n  - pencolor((r, g, b))\n    Set the pencolor to the RGB color represented by the tuple of\n    r, g, and b.  Each of r, g, and b must be between 0 and\n    colormode, where colormode is either 1.0 or 255 (see\n    colormode()).\n  - pencolor(r, g, b)\n    Set the pencolor to the RGB color represented by r, g, and b.\n    Each of r, g, and b must be between 0 and colormode.\n\nIf the turtle shape is a polygon, the outline of that polygon is\ndrawn with the newly set pencolor.\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.pencolor(\"brown\")\n    >>> turtle.pencolor()\n    'brown'\n    >>> colormode(255)\n    >>> turtle.pencolor(\"#32c18f\")\n    >>> turtle.pencolor()\n    (50.0, 193.0, 143.0)\n", k_1]
  names := #["_colorstr", "_pencolor", "pen", "_color"]
  localsplusnames := #["self", "args", "color"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen_pencolor_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pencolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 : Rt) (k_1 arg1 arg0 m4 self5 a7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_pencolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_color" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_pencolor" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen_pencolor_wp : w17bm_Lib_turtle_py_TPen_pencolor_spec := by
  unfold w17bm_Lib_turtle_py_TPen_pencolor_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_TPen_fillcolor_code (k_1 : Val) : Code :=
{
  name := "fillcolor"
  qualname := "TPen.fillcolor"
  flags := 201326599
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return or set the fillcolor.\n\nFour input formats are allowed:\n  - fillcolor()\n    Return the current fillcolor as color specification string,\n    possibly in tuple format (see example).  May be used as\n    input to another color(), pencolor(), fillcolor() or bgcolor() call.\n  - fillcolor(colorstring)\n    Set the fillcolor to colorstring, which is a Tk color\n    specification string, such as \"red\", \"yellow\", or \"#33cc8c\".\n  - fillcolor((r, g, b))\n    Set the fillcolor to the RGB color represented by the tuple of\n    r, g, and b.  Each of r, g, and b must be between 0 and\n    colormode, where colormode is either 1.0 or 255 (see\n    colormode()).\n  - fillcolor(r, g, b)\n    Set the fillcolor to the RGB color represented by r, g, and b.\n    Each of r, g, and b must be between 0 and colormode.\n\nIf the turtle shape is a polygon, the interior of that polygon is\ndrawn with the newly set fillcolor.\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.fillcolor(\"violet\")\n    >>> turtle.fillcolor()\n    'violet'\n    >>> colormode(255)\n    >>> turtle.fillcolor(\"#ffffff\")\n    >>> turtle.fillcolor()\n    (255.0, 255.0, 255.0)\n", k_1]
  names := #["_colorstr", "_fillcolor", "pen", "_color"]
  localsplusnames := #["self", "args", "color"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_TPen_fillcolor_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_fillcolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 : Rt) (k_1 arg1 arg0 m4 self5 a7 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_TPen_fillcolor_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "_color" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "_fillcolor" (rt3) = .ok a7 rt6) →
    (methodParts (m4) (rt6) = .ok none (rt6)) →
    (isFunction (m4) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [a7]) [] (rt6) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (call8) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17bm_Lib_turtle_py_TPen_fillcolor_wp : w17bm_Lib_turtle_py_TPen_fillcolor_spec := by
  unfold w17bm_Lib_turtle_py_TPen_fillcolor_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17bm_Lib_turtle_py_RawTurtle_setundobuffer_code : Code :=
{
  name := "setundobuffer"
  qualname := "RawTurtle.setundobuffer"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Set or disable the undo buffer.\n\nIf size is an integer, an empty undo buffer of the given size is\ninstalled. size is the maximum number of turtle actions that can\nbe undone by undo(). If size is None, the undo buffer is disabled.\n\nArgument:\n    size -- an integer or None\n\nExample (for a Turtle instance named turtle):\n    >>> turtle.setundobuffer(42)\n"]
  names := #["undobuffer", "Tbuffer"]
  localsplusnames := #["self", "size"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17bm_Lib_turtle_py_RawTurtle_setundobuffer_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_RawTurtle_setundobuffer_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "undobuffer" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 15 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_RawTurtle_setundobuffer_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (arg1 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "undobuffer" (.none) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17bm_Lib_turtle_py_RawTurtle_setundobuffer_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (arg1 ≠ .none) →
    (∀ ctx, evalCompareOp om ctx 58 (arg1) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 8 } (ev1) (rt2)))

theorem w17bm_Lib_turtle_py_RawTurtle_setundobuffer_wp : w17bm_Lib_turtle_py_RawTurtle_setundobuffer_spec := by
  unfold w17bm_Lib_turtle_py_RawTurtle_setundobuffer_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17bm-Lib-turtle-py-Vec2D---rmul--"
    pyFile := "Lib/turtle.py"
    pyFns := ["Vec2D.__rmul__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 4 paths, sha256=5f75b0504024d27b)."
    source := "Lib/turtle.py:Vec2D.__rmul__"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_Vec2D___rmul___spec
    thm := some ``w17bm_Lib_turtle_py_Vec2D___rmul___wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py---methodDict"
    pyFile := "Lib/turtle.py"
    pyFns := ["__methodDict"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=e7611adca605dfe9)."
    source := "Lib/turtle.py:__methodDict"
    status := .proven
    prop := ``w17bm_Lib_turtle_py___methodDict_spec
    thm := some ``w17bm_Lib_turtle_py___methodDict_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-ScrolledCanvas-reset"
    pyFile := "Lib/turtle.py"
    pyFns := ["ScrolledCanvas.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (16/16 non-trivial mutants killed, 9 paths, sha256=09b3ec6ac88aae82)."
    source := "Lib/turtle.py:ScrolledCanvas.reset"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_ScrolledCanvas_reset_spec
    thm := some ``w17bm_Lib_turtle_py_ScrolledCanvas_reset_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreenBase---init--"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreenBase.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (13/13 non-trivial mutants killed, 3 paths, sha256=47ab9df157d94b13)."
    source := "Lib/turtle.py:TurtleScreenBase.__init__"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreenBase___init___spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreenBase___init___wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreenBase--iscolorstring"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreenBase._iscolorstring"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=0b947bd7a0f7eede)."
    source := "Lib/turtle.py:TurtleScreenBase._iscolorstring"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreenBase__iscolorstring_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreenBase--bgcolor"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreenBase._bgcolor"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 4 paths, sha256=dc41937758ac4c9e)."
    source := "Lib/turtle.py:TurtleScreenBase._bgcolor"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreenBase__bgcolor_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreenBase--resize"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreenBase._resize"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 15 paths, sha256=1725ba300efa0f8d)."
    source := "Lib/turtle.py:TurtleScreenBase._resize"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreenBase__resize_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreenBase__resize_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-Shape---init--"
    pyFile := "Lib/turtle.py"
    pyFns := ["Shape.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (9/13 non-trivial mutants killed, 1 paths, sha256=8bd9fc548823b3d0)."
    source := "Lib/turtle.py:Shape.__init__"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_Shape___init___spec
    thm := some ``w17bm_Lib_turtle_py_Shape___init___wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-Tbuffer---init--"
    pyFile := "Lib/turtle.py"
    pyFns := ["Tbuffer.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=3ca49a5d17ef8033)."
    source := "Lib/turtle.py:Tbuffer.__init__"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_Tbuffer___init___spec
    thm := some ``w17bm_Lib_turtle_py_Tbuffer___init___wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-Tbuffer-reset"
    pyFile := "Lib/turtle.py"
    pyFns := ["Tbuffer.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 5 paths, sha256=daaf88224ed0b56d)."
    source := "Lib/turtle.py:Tbuffer.reset"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_Tbuffer_reset_spec
    thm := some ``w17bm_Lib_turtle_py_Tbuffer_reset_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreen-clear"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreen.clear"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 5 paths, sha256=d80104f437678e7d)."
    source := "Lib/turtle.py:TurtleScreen.clear"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreen_clear_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreen_clear_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreen-mode"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreen.mode"]
    statement := "Certified bytecode WP with E37 blind external spec (8/16 non-trivial mutants killed, 6 paths, sha256=bb4e07cabf841753)."
    source := "Lib/turtle.py:TurtleScreen.mode"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreen_mode_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreen_mode_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreen-register-shape"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreen.register_shape"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 6 paths, sha256=b9dbc2faebb7ac21)."
    source := "Lib/turtle.py:TurtleScreen.register_shape"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreen_register_shape_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreen_register_shape_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreen--color"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreen._color"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 2 paths, sha256=5900d769a5760c11)."
    source := "Lib/turtle.py:TurtleScreen._color"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreen__color_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreen__color_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreen-no-animation"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreen.no_animation"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=79d123485ba00ed7)."
    source := "Lib/turtle.py:TurtleScreen.no_animation"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreen_no_animation_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreen_no_animation_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreen-update"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreen.update"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=8d228ef39b929496)."
    source := "Lib/turtle.py:TurtleScreen.update"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreen_update_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreen_update_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TurtleScreen-save"
    pyFile := "Lib/turtle.py"
    pyFns := ["TurtleScreen.save"]
    statement := "Certified bytecode WP with E37 blind external spec (8/16 non-trivial mutants killed, 7 paths, sha256=1890e21817dfeb3c)."
    source := "Lib/turtle.py:TurtleScreen.save"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TurtleScreen_save_spec
    thm := some ``w17bm_Lib_turtle_py_TurtleScreen_save_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TNavigator--setDegreesPerAU"
    pyFile := "Lib/turtle.py"
    pyFns := ["TNavigator._setDegreesPerAU"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 1 paths, sha256=e498fc83c7a2402c)."
    source := "Lib/turtle.py:TNavigator._setDegreesPerAU"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_spec
    thm := some ``w17bm_Lib_turtle_py_TNavigator__setDegreesPerAU_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TNavigator--undo-sequence"
    pyFile := "Lib/turtle.py"
    pyFns := ["TNavigator._undo_sequence"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=79d123485ba00ed7)."
    source := "Lib/turtle.py:TNavigator._undo_sequence"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TNavigator__undo_sequence_spec
    thm := some ``w17bm_Lib_turtle_py_TNavigator__undo_sequence_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TNavigator-distance"
    pyFile := "Lib/turtle.py"
    pyFns := ["TNavigator.distance"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 10 paths, sha256=6c1c357d9c7992dd)."
    source := "Lib/turtle.py:TNavigator.distance"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TNavigator_distance_spec
    thm := some ``w17bm_Lib_turtle_py_TNavigator_distance_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TNavigator-heading"
    pyFile := "Lib/turtle.py"
    pyFns := ["TNavigator.heading"]
    statement := "Certified bytecode WP with E37 blind external spec (3/6 non-trivial mutants killed, 2 paths, sha256=cf2e4a98950624b6)."
    source := "Lib/turtle.py:TNavigator.heading"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TNavigator_heading_spec
    thm := some ``w17bm_Lib_turtle_py_TNavigator_heading_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen--reset"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen._reset"]
    statement := "Certified bytecode WP with E37 blind external spec (9/13 non-trivial mutants killed, 2 paths, sha256=e4379daae6023164)."
    source := "Lib/turtle.py:TPen._reset"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen__reset_spec
    thm := some ``w17bm_Lib_turtle_py_TPen__reset_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen-resizemode"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen.resizemode"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 5 paths, sha256=ad66442a9bb61c04)."
    source := "Lib/turtle.py:TPen.resizemode"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen_resizemode_spec
    thm := some ``w17bm_Lib_turtle_py_TPen_resizemode_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen-pensize"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen.pensize"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=69de388a052c8f04)."
    source := "Lib/turtle.py:TPen.pensize"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen_pensize_spec
    thm := some ``w17bm_Lib_turtle_py_TPen_pensize_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen-penup"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen.penup"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=27f344b224f990ad)."
    source := "Lib/turtle.py:TPen.penup"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen_penup_spec
    thm := some ``w17bm_Lib_turtle_py_TPen_penup_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen-pendown"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen.pendown"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=4a41f1da0eedbb39)."
    source := "Lib/turtle.py:TPen.pendown"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen_pendown_spec
    thm := some ``w17bm_Lib_turtle_py_TPen_pendown_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen-color"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen.color"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 2 paths, sha256=190d14cd31b8faf8)."
    source := "Lib/turtle.py:TPen.color"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen_color_spec
    thm := some ``w17bm_Lib_turtle_py_TPen_color_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen-pencolor"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen.pencolor"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=3621ffcfa0213f04)."
    source := "Lib/turtle.py:TPen.pencolor"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen_pencolor_spec
    thm := some ``w17bm_Lib_turtle_py_TPen_pencolor_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-TPen-fillcolor"
    pyFile := "Lib/turtle.py"
    pyFns := ["TPen.fillcolor"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=3621ffcfa0213f04)."
    source := "Lib/turtle.py:TPen.fillcolor"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_TPen_fillcolor_spec
    thm := some ``w17bm_Lib_turtle_py_TPen_fillcolor_wp },
  { id := "bytecode-wp-w17bm-Lib-turtle-py-RawTurtle-setundobuffer"
    pyFile := "Lib/turtle.py"
    pyFns := ["RawTurtle.setundobuffer"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=8443392af616df5e)."
    source := "Lib/turtle.py:RawTurtle.setundobuffer"
    status := .proven
    prop := ``w17bm_Lib_turtle_py_RawTurtle_setundobuffer_spec
    thm := some ``w17bm_Lib_turtle_py_RawTurtle_setundobuffer_wp }
]

end PyLean.Bytecode.Wave17bm
