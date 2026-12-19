import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 1 (Wave1a): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave1a

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

def w1a_Lib_fnmatch_py_translate_code : Code :=
{
  name := "translate"
  qualname := "translate"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Translate a shell PATTERN to a regular expression.\n\nThere is no way to quote meta-characters.\n", .str "*", .str "."]
  names := #["_translate", "_join_translated_parts"]
  localsplusnames := #["pat", "parts", "star_indices"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 18 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_fnmatch_py_translate_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_fnmatch_py_translate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_translate" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt9 rt11 : Rt) (g1 arg0 call3 u5 u6 g8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_fnmatch_py_translate_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_translate" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, .str "*", .str "."]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call3) 2 none : RM (List Val)) (rt4) = .ok [u5, u6] rt7) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_join_translated_parts" r = .ok g8 { r with rt := rt9 }) →
    (methodParts (g8) (rt9) = .ok none (rt9)) →
    (isFunction (g8) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [u5, u6]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w1a_Lib_fnmatch_py_translate_wp : w1a_Lib_fnmatch_py_translate_spec := by
  unfold w1a_Lib_fnmatch_py_translate_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseAddress___add___code : Code :=
{
  name := "__add__"
  qualname := "_BaseAddress.__add__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["isinstance", "int", "NotImplemented", "__class__"]
  localsplusnames := #["self", "other"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseAddress___add___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___add___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 rt19 : Rt) (g1 arg1 g3 call5 arg0 m10 self11 g12 call14 res16 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___add___code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "__class__" (rt8) = .ok (m10, self11) rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "int" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg0]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (call14) (arg1) (rt15) = .ok res16 rt17) →
    (methodParts (m10) (rt17) = .ok none (rt17)) →
    (isFunction (m10) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [res16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg1 g3 call5 g9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___add___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "NotImplemented" r = .ok g9 { r with rt := rt10 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (g9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseAddress___add___wp : w1a_Lib_ipaddress_py__BaseAddress___add___spec := by
  unfold w1a_Lib_ipaddress_py__BaseAddress___add___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseAddress___sub___code : Code :=
{
  name := "__sub__"
  qualname := "_BaseAddress.__sub__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["isinstance", "int", "NotImplemented", "__class__"]
  localsplusnames := #["self", "other"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseAddress___sub___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___sub___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 rt19 : Rt) (g1 arg1 g3 call5 arg0 m10 self11 g12 call14 res16 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___sub___code) →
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
    (∀ ctx, om.getMethod ctx (arg0) "__class__" (rt8) = .ok (m10, self11) rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "int" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (g12) (rt13) = .ok none (rt13)) →
    (isFunction (g12) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [arg0]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 10 (call14) (arg1) (rt15) = .ok res16 rt17) →
    (methodParts (m10) (rt17) = .ok none (rt17)) →
    (isFunction (m10) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [res16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg1 g3 call5 g9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___sub___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "NotImplemented" r = .ok g9 { r with rt := rt10 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (g9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseAddress___sub___wp : w1a_Lib_ipaddress_py__BaseAddress___sub___spec := by
  unfold w1a_Lib_ipaddress_py__BaseAddress___sub___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseAddress___repr___code : Code :=
{
  name := "__repr__"
  qualname := "_BaseAddress.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "(", .str ")"]
  names := #["__class__", "__name__", "str"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseAddress___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt10 rt12 : Rt) (arg0 a2 a4 g7 call9 : Val) (cv5 cv11 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseAddress___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.str ctx (a4) (rt3) = .ok (.str cv5) rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.repr ctx (call9) (rt10) = .ok (.str cv11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv5, Val.str "(", Val.str cv11, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseAddress___repr___wp : w1a_Lib_ipaddress_py__BaseAddress___repr___spec := by
  unfold w1a_Lib_ipaddress_py__BaseAddress___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseNetwork___repr___code : Code :=
{
  name := "__repr__"
  qualname := "_BaseNetwork.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "(", .str ")"]
  names := #["__class__", "__name__", "str"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseNetwork___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt10 rt12 : Rt) (arg0 a2 a4 g7 call9 : Val) (cv5 cv11 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.str ctx (a4) (rt3) = .ok (.str cv5) rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.repr ctx (call9) (rt10) = .ok (.str cv11) rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv5, Val.str "(", Val.str cv11, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseNetwork___repr___wp : w1a_Lib_ipaddress_py__BaseNetwork___repr___spec := by
  unfold w1a_Lib_ipaddress_py__BaseNetwork___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseNetwork___str___code : Code :=
{
  name := "__str__"
  qualname := "_BaseNetwork.__str__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "%s/%d"]
  names := #["network_address", "prefixlen"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseNetwork___str___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "prefixlen" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 6 (.str "%s/%d") (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple [a2, a4].toArray) }) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseNetwork___str___wp : w1a_Lib_ipaddress_py__BaseNetwork___str___spec := by
  unfold w1a_Lib_ipaddress_py__BaseNetwork___str___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_code : Code :=
{
  name := "with_prefixlen"
  qualname := "_BaseNetwork.with_prefixlen"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "%s/%d"]
  names := #["network_address", "_prefixlen"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_prefixlen" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 6 (.str "%s/%d") (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple [a2, a4].toArray) }) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_wp : w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_spec := by
  unfold w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_code : Code :=
{
  name := "with_netmask"
  qualname := "_BaseNetwork.with_netmask"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["network_address", "netmask"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 : Val) (cv3 cv7 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.str ctx (a2) (rt1) = .ok (.str cv3) rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "netmask" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.str ctx (a6) (rt5) = .ok (.str cv7) rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.str (String.join (([Val.str cv3, Val.str "/", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_wp : w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_spec := by
  unfold w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_code : Code :=
{
  name := "with_hostmask"
  qualname := "_BaseNetwork.with_hostmask"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["network_address", "hostmask"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 : Val) (cv3 cv7 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "network_address" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.str ctx (a2) (rt1) = .ok (.str cv3) rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "hostmask" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.str ctx (a6) (rt5) = .ok (.str cv7) rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.str (String.join (([Val.str cv3, Val.str "/", Val.str cv7] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_wp : w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_spec := by
  unfold w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_code : Code :=
{
  name := "_string_from_ip_int"
  qualname := "_BaseV4._string_from_ip_int"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "Turns a 32-bit integer into dotted decimal notation.\n\nArgs:\n    ip_int: An integer, the IP address.\n\nReturns:\n    The IP address as a string in dotted decimal notation.\n\n", .str ".", .str "big"]
  names := #["join", "map", "str", "to_bytes"]
  localsplusnames := #["cls", "ip_int"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 4 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx, om.getMethod ctx (.str ".") "join" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 rt14 rt16 : Rt) (m2 self3 g4 g6 arg1 m9 self10 call11 call13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (.str ".") "join" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "map" r = .ok g4 { r with rt := rt5 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "str" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getMethod ctx (arg1) "to_bytes" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [Val.int 4, .str "big"]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g4) (rt12) = .ok none (rt12)) →
    (isFunction (g4) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [g6, call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (methodParts (m2) (rt14) = .ok none (rt14)) →
    (isFunction (m2) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_wp : w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_spec := by
  unfold w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Address_is_reserved_code : Code :=
{
  name := "is_reserved"
  qualname := "IPv4Address.is_reserved"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Test if the address is otherwise IETF reserved.\n\nReturns:\n    A boolean, True if the address is within the\n    reserved IPv4 Network range.\n\n"]
  names := #["_constants", "_reserved_network"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Address_is_reserved_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_reserved_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_reserved_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "_reserved_network" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (arg0) (rt3) = .ok in5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Address_is_reserved_wp : w1a_Lib_ipaddress_py_IPv4Address_is_reserved_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Address_is_reserved_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Address_is_multicast_code : Code :=
{
  name := "is_multicast"
  qualname := "IPv4Address.is_multicast"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Test if the address is reserved for multicast use.\n\nReturns:\n    A boolean, True if the address is multicast.\n    See RFC 3171 for details.\n\n"]
  names := #["_constants", "_multicast_network"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Address_is_multicast_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_multicast_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_multicast_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "_multicast_network" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (arg0) (rt3) = .ok in5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Address_is_multicast_wp : w1a_Lib_ipaddress_py_IPv4Address_is_multicast_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Address_is_multicast_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_code : Code :=
{
  name := "is_unspecified"
  qualname := "IPv4Address.is_unspecified"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Test if the address is unspecified.\n\nReturns:\n    A boolean, True if this is the unspecified address as defined in\n    RFC 5735 3.\n\n"]
  names := #["_constants", "_unspecified_address"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 cmp5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "_unspecified_address" (rt1) = .ok a4 rt3) →
    (∀ ctx, evalCompareOp om ctx 72 (arg0) (a4) (rt3) = .ok cmp5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (cmp5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_wp : w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Address_is_loopback_code : Code :=
{
  name := "is_loopback"
  qualname := "IPv4Address.is_loopback"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Test if the address is a loopback address.\n\nReturns:\n    A boolean, True if the address is a loopback per RFC 3330.\n\n"]
  names := #["_constants", "_loopback_network"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Address_is_loopback_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_loopback_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_loopback_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "_loopback_network" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (arg0) (rt3) = .ok in5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Address_is_loopback_wp : w1a_Lib_ipaddress_py_IPv4Address_is_loopback_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Address_is_loopback_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Address_is_link_local_code : Code :=
{
  name := "is_link_local"
  qualname := "IPv4Address.is_link_local"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Test if the address is reserved for link-local.\n\nReturns:\n    A boolean, True if the address is link-local per RFC 3927.\n\n"]
  names := #["_constants", "_linklocal_network"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Address_is_link_local_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_link_local_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_is_link_local_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "_linklocal_network" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (arg0) (rt3) = .ok in5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Address_is_link_local_wp : w1a_Lib_ipaddress_py_IPv4Address_is_link_local_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Address_is_link_local_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_code : Code :=
{
  name := "ipv6_mapped"
  qualname := "IPv4Address.ipv6_mapped"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return the IPv4-mapped IPv6 address.\n\nReturns:\n    The IPv4-mapped IPv6 address per RFC 4291.\n\n", .str "::ffff:"]
  names := #["IPv6Address"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "IPv6Address" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg0 fmt3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "IPv6Address" r = .ok g1 { r with rt := rt2 }) →
    (∀ sv, (arg0) ≠ .str sv) →
    (∀ ctx, om.format ctx (arg0) .null (rt2) = .ok fmt3 rt4) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str (String.join (([Val.str "::ffff:", fmt3] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_wp : w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Interface___str___code : Code :=
{
  name := "__str__"
  qualname := "IPv4Interface.__str__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "%s/%d"]
  names := #["_string_from_ip_int", "_ip", "_prefixlen"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Interface___str___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt8 rt11 : Rt) (arg0 m2 self3 a5 call6 a9 res10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface___str___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" (rt1) = .ok a5 rt4) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_prefixlen" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 6 (.str "%s/%d") (.ref (rt8).heap.size) ({ rt8 with heap := (rt8).heap.push (.tuple [call6, a9].toArray) }) = .ok res10 rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (res10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Interface___str___wp : w1a_Lib_ipaddress_py_IPv4Interface___str___spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Interface___str___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_code : Code :=
{
  name := "with_prefixlen"
  qualname := "IPv4Interface.with_prefixlen"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["_string_from_ip_int", "_ip", "_prefixlen"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt9 rt10 rt13 : Rt) (arg0 m2 self3 a5 call6 a11 : Val) (cv8 cv12 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" (rt1) = .ok a5 rt4) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.str ctx (call6) (rt7) = .ok (.str cv8) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "_prefixlen" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.str ctx (a11) (rt10) = .ok (.str cv12) rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv8, Val.str "/", Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_wp : w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_code : Code :=
{
  name := "with_netmask"
  qualname := "IPv4Interface.with_netmask"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["_string_from_ip_int", "_ip", "netmask"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt9 rt10 rt13 : Rt) (arg0 m2 self3 a5 call6 a11 : Val) (cv8 cv12 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" (rt1) = .ok a5 rt4) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.str ctx (call6) (rt7) = .ok (.str cv8) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "netmask" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.str ctx (a11) (rt10) = .ok (.str cv12) rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv8, Val.str "/", Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_wp : w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_code : Code :=
{
  name := "with_hostmask"
  qualname := "IPv4Interface.with_hostmask"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["_string_from_ip_int", "_ip", "hostmask"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt9 rt10 rt13 : Rt) (arg0 m2 self3 a5 call6 a11 : Val) (cv8 cv12 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" (rt1) = .ok a5 rt4) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.str ctx (call6) (rt7) = .ok (.str cv8) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "hostmask" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.str ctx (a11) (rt10) = .ok (.str cv12) rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv8, Val.str "/", Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_wp : w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_spec := by
  unfold w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv6Address_is_site_local_code : Code :=
{
  name := "is_site_local"
  qualname := "IPv6Address.is_site_local"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Test if the address is reserved for site-local.\n\nNote that the site-local address space has been deprecated by RFC 3879.\nUse is_private to test if this address is in the space of unique local\naddresses as defined by RFC 4193.\n\nReturns:\n    A boolean, True if the address is reserved per RFC 3513 2.5.6.\n\n"]
  names := #["_constants", "_sitelocal_network"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv6Address_is_site_local_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Address_is_site_local_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val) (in5 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Address_is_site_local_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_constants" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "_sitelocal_network" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.contains ctx (a4) (arg0) (rt3) = .ok in5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.bool (((if in5 then 1 else 0) ^^^ 0) != 0)) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv6Address_is_site_local_wp : w1a_Lib_ipaddress_py_IPv6Address_is_site_local_spec := by
  unfold w1a_Lib_ipaddress_py_IPv6Address_is_site_local_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv6Address_teredo_code : Code :=
{
  name := "teredo"
  qualname := "IPv6Address.teredo"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Tuple of embedded teredo IPs.\n\nReturns:\n    Tuple of the (server, client) IPs or None if the address\n    doesn't appear to be a teredo address (doesn't start with\n    2001::/32)\n\n", .int (536936448), .int (4294967295)]
  names := #["_ip", "IPv4Address"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 96 }, { op := .BINARY_OP, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 64 }, { op := .BINARY_OP, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_INVERT, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv6Address_teredo_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Address_teredo_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w1a_Lib_ipaddress_py_IPv6Address_teredo_wp : w1a_Lib_ipaddress_py_IPv6Address_teredo_spec := by
  unfold w1a_Lib_ipaddress_py_IPv6Address_teredo_spec
  intros
  bytecode_wp


def w1a_Lib_ipaddress_py_IPv6Address_sixtofour_code : Code :=
{
  name := "sixtofour"
  qualname := "IPv6Address.sixtofour"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return the IPv4 6to4 embedded address.\n\nReturns:\n    The IPv4 6to4-embedded address if present or None if the\n    address doesn't appear to contain a 6to4 embedded address.\n\n", .int (8194), .int (4294967295)]
  names := #["_ip", "IPv4Address"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 112 }, { op := .BINARY_OP, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 80 }, { op := .BINARY_OP, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv6Address_sixtofour_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Address_sixtofour_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w1a_Lib_ipaddress_py_IPv6Address_sixtofour_wp : w1a_Lib_ipaddress_py_IPv6Address_sixtofour_spec := by
  unfold w1a_Lib_ipaddress_py_IPv6Address_sixtofour_spec
  intros
  bytecode_wp


def w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_code : Code :=
{
  name := "with_prefixlen"
  qualname := "IPv6Interface.with_prefixlen"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["_string_from_ip_int", "_ip", "_prefixlen"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt9 rt10 rt13 : Rt) (arg0 m2 self3 a5 call6 a11 : Val) (cv8 cv12 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" (rt1) = .ok a5 rt4) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.str ctx (call6) (rt7) = .ok (.str cv8) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "_prefixlen" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.str ctx (a11) (rt10) = .ok (.str cv12) rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv8, Val.str "/", Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_wp : w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_spec := by
  unfold w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_code : Code :=
{
  name := "with_netmask"
  qualname := "IPv6Interface.with_netmask"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["_string_from_ip_int", "_ip", "netmask"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt9 rt10 rt13 : Rt) (arg0 m2 self3 a5 call6 a11 : Val) (cv8 cv12 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" (rt1) = .ok a5 rt4) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.str ctx (call6) (rt7) = .ok (.str cv8) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "netmask" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.str ctx (a11) (rt10) = .ok (.str cv12) rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv8, Val.str "/", Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_wp : w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_spec := by
  unfold w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_code : Code :=
{
  name := "with_hostmask"
  qualname := "IPv6Interface.with_hostmask"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "/"]
  names := #["_string_from_ip_int", "_ip", "hostmask"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt7 rt9 rt10 rt13 : Rt) (arg0 m2 self3 a5 call6 a11 : Val) (cv8 cv12 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_string_from_ip_int" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_ip" (rt1) = .ok a5 rt4) →
    (methodParts (m2) (rt4) = .ok none (rt4)) →
    (isFunction (m2) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5]) [] (rt4) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.str ctx (call6) (rt7) = .ok (.str cv8) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "hostmask" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.str ctx (a11) (rt10) = .ok (.str cv12) rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.str (String.join (([Val.str cv8, Val.str "/", Val.str cv12] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_wp : w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_spec := by
  unfold w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_code : Code :=
{
  name := "_munge_whitespace"
  qualname := "TextWrapper._munge_whitespace"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "_munge_whitespace(text : string) -> string\n\nMunge whitespace in text: expand tabs and convert all other\nwhitespace characters to spaces.  Eg. \" foo\\tbar\\n\\nbaz\"\nbecomes \" foo    bar  baz\".\n"]
  names := #["expand_tabs", "expandtabs", "tabsize", "replace_whitespace", "translate", "unicode_whitespace_trans"]
  localsplusnames := #["self", "text"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "expand_tabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt11 rt12 rt15 rt16 rt19 rt22 : Rt) (arg0 a2 arg1 m6 self7 a9 call10 a13 m17 self18 a20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "expand_tabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (arg1) "expandtabs" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "tabsize" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "replace_whitespace" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok true rt15) →
    (∀ ctx, om.getMethod ctx (call10) "translate" (rt15) = .ok (m17, self18) rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "unicode_whitespace_trans" (rt16) = .ok a20 rt19) →
    (methodParts (m17) (rt19) = .ok none (rt19)) →
    (isFunction (m17) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt11 rt12 rt15 : Rt) (arg0 a2 arg1 m6 self7 a9 call10 a13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "expand_tabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (arg1) "expandtabs" (rt4) = .ok (m6, self7) rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "tabsize" (rt5) = .ok a9 rt8) →
    (methodParts (m6) (rt8) = .ok none (rt8)) →
    (isFunction (m6) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [a9]) [] (rt8) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "replace_whitespace" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok false rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call10) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt15 : Rt) (arg0 a2 a6 arg1 m10 self11 a13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "expand_tabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "replace_whitespace" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getMethod ctx (arg1) "translate" (rt8) = .ok (m10, self11) rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "unicode_whitespace_trans" (rt9) = .ok a13 rt12) →
    (methodParts (m10) (rt12) = .ok none (rt12)) →
    (isFunction (m10) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [a13]) [] (rt12) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call14) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 : Rt) (arg0 a2 a6 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "expand_tabs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "replace_whitespace" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (arg1) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_wp : w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_spec := by
  unfold w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_textwrap_py_TextWrapper__split_code : Code :=
{
  name := "_split"
  qualname := "TextWrapper._split"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "_split(text : string) -> [string]\n\nSplit the text to wrap into indivisible chunks.  Chunks are\nnot quite the same as words; see _wrap_chunks() for full\ndetails.  As an example, the text\n  Look, goof-ball -- use the -b option!\nbreaks into the following chunks:\n  'Look,', ' ', 'goof-', 'ball', ' ', '--', ' ',\n  'use', ' ', 'the', ' ', '-b', ' ', 'option!'\nif break_on_hyphens is True, or in:\n  'Look,', ' ', 'goof-ball', ' ', '--', ' ',\n  'use', ' ', 'the', ' ', '-b', ' ', option!'\notherwise.\n"]
  names := #["break_on_hyphens", "wordsep_re", "split", "wordsep_simple_re"]
  localsplusnames := #["self", "text", "chunks", "c"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 27 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_FAST_AND_CLEAR, arg := 3 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 51 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 3 }, { op := .RERAISE, arg := 0 }]
}

def w1a_Lib_textwrap_py_TextWrapper__split_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper__split_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "break_on_hyphens" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))

theorem w1a_Lib_textwrap_py_TextWrapper__split_wp : w1a_Lib_textwrap_py_TextWrapper__split_spec := by
  unfold w1a_Lib_textwrap_py_TextWrapper__split_spec
  intros
  bytecode_wp


def w1a_Lib_textwrap_py_TextWrapper_fill_code : Code :=
{
  name := "fill"
  qualname := "TextWrapper.fill"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "fill(text : string) -> string\n\nReformat the single paragraph in 'text' to fit in lines of no\nmore than 'self.width' columns, and return a new string\ncontaining the entire wrapped paragraph.\n", .str "\n"]
  names := #["join", "wrap"]
  localsplusnames := #["self", "text"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_textwrap_py_TextWrapper_fill_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper_fill_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx, om.getMethod ctx (.str "\n") "join" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt8 rt10 : Rt) (m2 self3 arg0 m5 self6 arg1 call7 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_textwrap_py_TextWrapper_fill_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (.str "\n") "join" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getMethod ctx (arg0) "wrap" (rt1) = .ok (m5, self6) rt4) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [arg1]) [] (rt4) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (m2) (rt8) = .ok none (rt8)) →
    (isFunction (m2) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [call7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w1a_Lib_textwrap_py_TextWrapper_fill_wp : w1a_Lib_textwrap_py_TextWrapper_fill_spec := by
  unfold w1a_Lib_textwrap_py_TextWrapper_fill_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w1a_Lib_difflib_py__calculate_ratio_code : Code :=
{
  name := "_calculate_ratio"
  qualname := "_calculate_ratio"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.float (UInt64.ofNat 4611686018427387904), .float (UInt64.ofNat 4607182418800017408)]
  names := #[]
  localsplusnames := #["matches", "length"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w1a_Lib_difflib_py__calculate_ratio_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_difflib_py__calculate_ratio_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (arg1 arg0 res3 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_difflib_py__calculate_ratio_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4611686018427387904)) (arg0) (rt2) = .ok res3 rt4) →
    (∀ ctx, om.binaryOp ctx 11 (res3) (arg1) (rt4) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w1a_Lib_difflib_py__calculate_ratio_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.float (UInt64.ofNat 4607182418800017408)) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w1a_Lib_difflib_py__calculate_ratio_wp : w1a_Lib_difflib_py__calculate_ratio_spec := by
  unfold w1a_Lib_difflib_py__calculate_ratio_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w1a-Lib-fnmatch-py-translate"
    pyFile := "Lib/fnmatch.py"
    pyFns := ["translate"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=a21278cad588e723)."
    source := "Lib/fnmatch.py:translate"
    status := .proven
    prop := ``w1a_Lib_fnmatch_py_translate_spec
    thm := some ``w1a_Lib_fnmatch_py_translate_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseAddress---add--"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseAddress.__add__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=161d72b136398221)."
    source := "Lib/ipaddress.py:_BaseAddress.__add__"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseAddress___add___spec
    thm := some ``w1a_Lib_ipaddress_py__BaseAddress___add___wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseAddress---sub--"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseAddress.__sub__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=0e144a66b9360b5e)."
    source := "Lib/ipaddress.py:_BaseAddress.__sub__"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseAddress___sub___spec
    thm := some ``w1a_Lib_ipaddress_py__BaseAddress___sub___wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseAddress---repr--"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseAddress.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=0826d63c2be2b427)."
    source := "Lib/ipaddress.py:_BaseAddress.__repr__"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseAddress___repr___spec
    thm := some ``w1a_Lib_ipaddress_py__BaseAddress___repr___wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseNetwork---repr--"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseNetwork.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=0826d63c2be2b427)."
    source := "Lib/ipaddress.py:_BaseNetwork.__repr__"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseNetwork___repr___spec
    thm := some ``w1a_Lib_ipaddress_py__BaseNetwork___repr___wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseNetwork---str--"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseNetwork.__str__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=5d940222517928e5)."
    source := "Lib/ipaddress.py:_BaseNetwork.__str__"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseNetwork___str___spec
    thm := some ``w1a_Lib_ipaddress_py__BaseNetwork___str___wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseNetwork-with-prefixlen"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseNetwork.with_prefixlen"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=5d940222517928e5)."
    source := "Lib/ipaddress.py:_BaseNetwork.with_prefixlen"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_spec
    thm := some ``w1a_Lib_ipaddress_py__BaseNetwork_with_prefixlen_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseNetwork-with-netmask"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseNetwork.with_netmask"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=4b305d42a513e7f1)."
    source := "Lib/ipaddress.py:_BaseNetwork.with_netmask"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_spec
    thm := some ``w1a_Lib_ipaddress_py__BaseNetwork_with_netmask_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseNetwork-with-hostmask"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseNetwork.with_hostmask"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=4b305d42a513e7f1)."
    source := "Lib/ipaddress.py:_BaseNetwork.with_hostmask"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_spec
    thm := some ``w1a_Lib_ipaddress_py__BaseNetwork_with_hostmask_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py--BaseV4--string-from-ip-int"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["_BaseV4._string_from_ip_int"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=21736488235a2526)."
    source := "Lib/ipaddress.py:_BaseV4._string_from_ip_int"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_spec
    thm := some ``w1a_Lib_ipaddress_py__BaseV4__string_from_ip_int_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Address-is-reserved"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Address.is_reserved"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a204ac7ee5664780)."
    source := "Lib/ipaddress.py:IPv4Address.is_reserved"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Address_is_reserved_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Address_is_reserved_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Address-is-multicast"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Address.is_multicast"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a204ac7ee5664780)."
    source := "Lib/ipaddress.py:IPv4Address.is_multicast"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Address_is_multicast_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Address_is_multicast_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Address-is-unspecified"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Address.is_unspecified"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=e92c14baeda00364)."
    source := "Lib/ipaddress.py:IPv4Address.is_unspecified"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Address_is_unspecified_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Address-is-loopback"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Address.is_loopback"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a204ac7ee5664780)."
    source := "Lib/ipaddress.py:IPv4Address.is_loopback"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Address_is_loopback_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Address_is_loopback_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Address-is-link-local"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Address.is_link_local"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a204ac7ee5664780)."
    source := "Lib/ipaddress.py:IPv4Address.is_link_local"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Address_is_link_local_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Address_is_link_local_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Address-ipv6-mapped"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Address.ipv6_mapped"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=7b3dd452f24bd603)."
    source := "Lib/ipaddress.py:IPv4Address.ipv6_mapped"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Address_ipv6_mapped_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Interface---str--"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Interface.__str__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=47dd5b0bef065276)."
    source := "Lib/ipaddress.py:IPv4Interface.__str__"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Interface___str___spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Interface___str___wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Interface-with-prefixlen"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Interface.with_prefixlen"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3f018b8d7f65def6)."
    source := "Lib/ipaddress.py:IPv4Interface.with_prefixlen"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Interface_with_prefixlen_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Interface-with-netmask"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Interface.with_netmask"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3f018b8d7f65def6)."
    source := "Lib/ipaddress.py:IPv4Interface.with_netmask"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Interface_with_netmask_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv4Interface-with-hostmask"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv4Interface.with_hostmask"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3f018b8d7f65def6)."
    source := "Lib/ipaddress.py:IPv4Interface.with_hostmask"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv4Interface_with_hostmask_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv6Address-is-site-local"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv6Address.is_site_local"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=a204ac7ee5664780)."
    source := "Lib/ipaddress.py:IPv6Address.is_site_local"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv6Address_is_site_local_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv6Address_is_site_local_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv6Address-teredo"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv6Address.teredo"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 1 paths, sha256=38d667f306810370)."
    source := "Lib/ipaddress.py:IPv6Address.teredo"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv6Address_teredo_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv6Address_teredo_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv6Address-sixtofour"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv6Address.sixtofour"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 1 paths, sha256=195e9b853680e018)."
    source := "Lib/ipaddress.py:IPv6Address.sixtofour"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv6Address_sixtofour_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv6Address_sixtofour_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv6Interface-with-prefixlen"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv6Interface.with_prefixlen"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3f018b8d7f65def6)."
    source := "Lib/ipaddress.py:IPv6Interface.with_prefixlen"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv6Interface_with_prefixlen_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv6Interface-with-netmask"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv6Interface.with_netmask"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3f018b8d7f65def6)."
    source := "Lib/ipaddress.py:IPv6Interface.with_netmask"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv6Interface_with_netmask_wp },
  { id := "bytecode-wp-w1a-Lib-ipaddress-py-IPv6Interface-with-hostmask"
    pyFile := "Lib/ipaddress.py"
    pyFns := ["IPv6Interface.with_hostmask"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3f018b8d7f65def6)."
    source := "Lib/ipaddress.py:IPv6Interface.with_hostmask"
    status := .proven
    prop := ``w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_spec
    thm := some ``w1a_Lib_ipaddress_py_IPv6Interface_with_hostmask_wp },
  { id := "bytecode-wp-w1a-Lib-textwrap-py-TextWrapper--munge-whitespace"
    pyFile := "Lib/textwrap.py"
    pyFns := ["TextWrapper._munge_whitespace"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 5 paths, sha256=1544e4572453f13b)."
    source := "Lib/textwrap.py:TextWrapper._munge_whitespace"
    status := .proven
    prop := ``w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_spec
    thm := some ``w1a_Lib_textwrap_py_TextWrapper__munge_whitespace_wp },
  { id := "bytecode-wp-w1a-Lib-textwrap-py-TextWrapper--split"
    pyFile := "Lib/textwrap.py"
    pyFns := ["TextWrapper._split"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 1 paths, sha256=eaedddb613ab0bfa)."
    source := "Lib/textwrap.py:TextWrapper._split"
    status := .proven
    prop := ``w1a_Lib_textwrap_py_TextWrapper__split_spec
    thm := some ``w1a_Lib_textwrap_py_TextWrapper__split_wp },
  { id := "bytecode-wp-w1a-Lib-textwrap-py-TextWrapper-fill"
    pyFile := "Lib/textwrap.py"
    pyFns := ["TextWrapper.fill"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8b1e1594f2c6de24)."
    source := "Lib/textwrap.py:TextWrapper.fill"
    status := .proven
    prop := ``w1a_Lib_textwrap_py_TextWrapper_fill_spec
    thm := some ``w1a_Lib_textwrap_py_TextWrapper_fill_wp },
  { id := "bytecode-wp-w1a-Lib-difflib-py--calculate-ratio"
    pyFile := "Lib/difflib.py"
    pyFns := ["_calculate_ratio"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=62e8c220a8820ecb)."
    source := "Lib/difflib.py:_calculate_ratio"
    status := .proven
    prop := ``w1a_Lib_difflib_py__calculate_ratio_spec
    thm := some ``w1a_Lib_difflib_py__calculate_ratio_wp }
]

end PyLean.Bytecode.Wave1a
