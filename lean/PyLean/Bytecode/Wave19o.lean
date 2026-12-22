import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTacticExt

/-!
Wave 19 (Wave19o): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp_v3` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave19o

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w19o_Lib_unittest_mock_py__patch_copy_code : Code :=
{
  name := "copy"
  qualname := "_patch.copy"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.none]
  names := #["_patch", "getter", "attribute", "new", "spec", "create", "spec_set", "autospec", "new_callable", "kwargs", "attribute_name", "additional_patchers", "copy"]
  localsplusnames := #["self", "patcher", "p"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 34 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[194, 13, 26, 66, 49, 4]
}

def w19o_Lib_unittest_mock_py__patch_copy_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__patch_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_patch" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt22 rt23 rt25 rt26 rt30 rt31 rt32 : Rt) (g1 arg0 a4 a6 a8 a10 a12 a14 a16 a18 a20 call21 a24 a27 arg2 it28 idx29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__patch_copy_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_patch" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "getter" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "attribute" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (arg0) "new" (rt5) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "spec" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "create" (rt9) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "spec_set" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "autospec" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "new_callable" (rt15) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "kwargs" (rt17) = .ok a20 rt19) →
    (methodParts (g1) (rt19) = .ok none (rt19)) →
    (isFunction (g1) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, a6, a8, a10, a12, a14, a16, a18, a20]) [] (rt19) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "attribute_name" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.setAttr ctx (call21) "attribute_name" (a24) (rt23) = .ok () rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "additional_patchers" (rt25) = .ok a27 rt26) →
    (∀ e c, (getIterStack e c (a27) : RM (List Val)) ({ rt26 with heap := (rt26).heap.push (.list ([] : List Val).toArray) }) = .ok [it28, idx29] rt30) →
    (∀ e, (virtualNext e (it28) (idx29) : RM (Option (Val × Val))) (rt30) = .ok none rt31) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call21) "additional_patchers" (.ref (rt26).heap.size) (rt31) = .ok () rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (call21) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w19o_Lib_unittest_mock_py__patch_copy_wp : w19o_Lib_unittest_mock_py__patch_copy_spec := by
  unfold w19o_Lib_unittest_mock_py__patch_copy_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_code (k_0 : Val) : Code :=
{
  name := "decorate_callable"
  qualname := "_patch_dict.decorate_callable"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 2
  nfreevars := 0
  stacksize := 3
  consts := #[k_0]
  names := #["wraps"]
  localsplusnames := #["self", "f", "_inner"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) } → loadGlobal e "wraps" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 : Rt) (k_0 arg0 arg1 g1 dv3 call5 fn7 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) } → loadGlobal e "wraps" r = .ok g1 { r with rt := rt2 }) →
    (cellGet (Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [dv3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn7 rt8) →
    ((setFuncAttrBody 8 (.ref (rt6).heap.size) (fn7) : RM Unit) (rt8) = .ok () rt9) →
    (methodParts (call5) (rt9) = .ok none (rt9)) →
    (isFunction (call5) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (call5) (withSelf (fn7) []) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_wp : w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_spec := by
  unfold w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_code (k_0 : Val) : Code :=
{
  name := "decorate_async_callable"
  qualname := "_patch_dict.decorate_async_callable"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 2
  nfreevars := 0
  stacksize := 3
  consts := #[k_0]
  names := #["wraps"]
  localsplusnames := #["self", "f", "_inner"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 arg0 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) } → loadGlobal e "wraps" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 : Rt) (k_0 arg0 arg1 g1 dv3 call5 fn7 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) } → loadGlobal e "wraps" r = .ok g1 { r with rt := rt2 }) →
    (cellGet (Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (rt2) = .ok dv3 rt4) →
    ((dv3 : Val) ≠ Val.null) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [dv3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt6 with heap := (rt6).heap.push (.tuple ([Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn7 rt8) →
    ((setFuncAttrBody 8 (.ref (rt6).heap.size) (fn7) : RM Unit) (rt8) = .ok () rt9) →
    (methodParts (call5) (rt9) = .ok none (rt9)) →
    (isFunction (call5) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (call5) (withSelf (fn7) []) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_wp : w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_spec := by
  unfold w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_unittest_mock_py__get_method_code (k_1 : Val) : Code :=
{
  name := "_get_method"
  qualname := "_get_method"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 1
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Turns a callable object (like a mock) into a real function", k_1]
  names := #["__name__"]
  localsplusnames := #["name", "func", "method"]
  instrs := #[{ op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_unittest_mock_py__get_method_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (k_1 arg1 fn1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__get_method_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (fn1) "__name__" (arg0) (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 10 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 : Rt) (k_1 arg1 fn1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_mock_py__get_method_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg1)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (fn1) "__name__" (arg0) (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (fn1) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19o_Lib_unittest_mock_py__get_method_wp : w19o_Lib_unittest_mock_py__get_method_spec := by
  unfold w19o_Lib_unittest_mock_py__get_method_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_code : Code :=
{
  name := "inner"
  qualname := "TestResult.addUnexpectedSuccess"
  flags := 31
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 1
  stacksize := 5
  consts := #[.str "failfast"]
  names := #["getattr", "stop"]
  localsplusnames := #["self", "args", "kw", "method"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_DEREF, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt11 rt13 rt15 rt16 rt17 rt19 : Rt) (cf2 g3 arg0 call5 dv9 arg1 intr12 mp14 arg2 callex18 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .str "failfast", .bool false]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (cellGet (cf2) (rt8) = .ok dv9 rt10) →
    ((dv9 : Val) ≠ Val.null) →
    (∀ ctx, om.listExtend ctx (.ref (rt10).heap.size) (arg1) ({ rt10 with heap := (rt10).heap.push (.list ([arg0] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt10).heap.size) (rt11) = .ok intr12 rt13) →
    (mkDict (rt13) = .ok mp14 rt15) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp14) : RM Unit) (rt15) = .ok () rt16) →
    (∀ ctx, om.dictMerge ctx (mp14) (arg2) (rt16) = .ok none rt17) →
    ((isExactTuple (intr12) : RM Bool) (rt17) = .ok true (rt17)) →
    ((isFunction (dv9) : RM Bool) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.callDict ctx (dv9) (intr12) (mp14) (rt17) = .ok callex18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (callex18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_wp : w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_spec := by
  unfold w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_urllib_request_py_Request_header_items_code : Code :=
{
  name := "header_items"
  qualname := "Request.header_items"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["unredirected_hdrs", "headers", "list", "items"]
  localsplusnames := #["self", "hdrs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DICT_UPDATE, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DICT_UPDATE, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_urllib_request_py_Request_header_items_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (mp1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_urllib_request_py_Request_header_items_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "unredirected_hdrs" (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 rt6 rt7 rt9 rt11 rt12 rt16 rt18 : Rt) (mp1 arg0 a5 a8 g10 m13 self14 call15 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_urllib_request_py_Request_header_items_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "unredirected_hdrs" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.dictUpdate ctx (mp1) (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "headers" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.dictUpdate ctx (mp1) (a8) (rt7) = .ok () rt9) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "list" r = .ok g10 { r with rt := rt11 }) →
    (∀ ctx, om.getMethod ctx (mp1) "items" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g10) (rt16) = .ok none (rt16)) →
    (isFunction (g10) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w19o_Lib_urllib_request_py_Request_header_items_wp : w19o_Lib_urllib_request_py_Request_header_items_spec := by
  unfold w19o_Lib_urllib_request_py_Request_header_items_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_code : Code :=
{
  name := "clear"
  qualname := "DOMEventStream.clear"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Release the parser and the document."]
  names := #["pulldom", "clear", "parser", "stream"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .DELETE_ATTR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt9 rt10 : Rt) (arg0 a2 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "pulldom" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "clear" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.delAttr ctx (arg0) "pulldom" (rt7) = .ok () rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "parser" (.none) (rt8) = .ok () rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (.none) (rt9) = .ok () rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_wp : w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_spec := by
  unfold w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_xml_etree_ElementPath_py_prepare_star_code (k_0 : Val) : Code :=
{
  name := "prepare_star"
  qualname := "prepare_star"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[k_0]
  names := #[]
  localsplusnames := #["next", "token", "select"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_xml_etree_ElementPath_py_prepare_star_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 fn1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_xml_etree_ElementPath_py_prepare_star_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (fn1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }

theorem w19o_Lib_xml_etree_ElementPath_py_prepare_star_wp : w19o_Lib_xml_etree_ElementPath_py_prepare_star_spec := by
  unfold w19o_Lib_xml_etree_ElementPath_py_prepare_star_spec
  intros
  bytecode_wp_v3


def w19o_Lib_xml_etree_ElementPath_py_prepare_self_code (k_0 : Val) : Code :=
{
  name := "prepare_self"
  qualname := "prepare_self"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[k_0]
  names := #[]
  localsplusnames := #["next", "token", "select"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_xml_etree_ElementPath_py_prepare_self_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 fn1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_xml_etree_ElementPath_py_prepare_self_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fn1 rt2) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (fn1) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }

theorem w19o_Lib_xml_etree_ElementPath_py_prepare_self_wp : w19o_Lib_xml_etree_ElementPath_py_prepare_self_spec := by
  unfold w19o_Lib_xml_etree_ElementPath_py_prepare_self_spec
  intros
  bytecode_wp_v3


def w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_code (k_1 : Val) (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "get_screen_overlays"
  qualname := "CompletingReader.get_screen_overlays"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.int (1), k_1, k_2, k_3]
  names := #["cmpltn_menu_visible", "ScreenOverlay", "lxy", "tuple", "cmpltn_menu"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 2 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .JUMP_FORWARD, arg := 22 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cmpltn_menu_visible" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_1 k_2 k_3 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cmpltn_menu_visible" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (k_3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt10 rt12 rt14 rt16 rt17 rt20 rt21 rt23 rt26 : Rt) (k_1 k_2 k_3 arg0 a2 g5 a8 res9 res11 g13 fn15 a18 call19 intr22 callkw25 : Val) (kw24 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_code k_1 k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cmpltn_menu_visible" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "ScreenOverlay" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "lxy" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.binaryOp ctx 26 (a8) (Val.int 1) (rt7) = .ok res9 rt10) →
    (∀ ctx, om.binaryOp ctx 0 (res9) (Val.int 1) (rt10) = .ok res11 rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "tuple" r = .ok g13 { r with rt := rt14 }) →
    (((((if pyIs (rt14) (g13) (.cls "tuple") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt14 with heap := (rt14).heap.push (.list ([] : List Val).toArray) }) = .ok fn15 rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "cmpltn_menu" (rt16) = .ok a18 rt17) →
    (methodParts (fn15) (rt17) = .ok none (rt17)) →
    (isFunction (fn15) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (fn15) (withSelf (a18) []) [] (rt17) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ e, (virtualNext e (call19) (.null) : RM (Option (Val × Val))) (rt20) = .ok none rt21) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt14).heap.size) (rt21) = .ok intr22 rt23) →
    (kwNames (k_2) (rt23) = .ok kw24 (rt23)) →
    (methodParts (g5) (rt23) = .ok none (rt23)) →
    (isFunction (g5) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [res11, intr22, .bool true]) kw24 (rt23) = .ok callkw25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.ref (rt26).heap.size) { { rt26 with heap := (rt26).heap.push (.tuple ([callkw25] : List Val).toArray) } with pyRecursionRemaining := ({ rt26 with heap := (rt26).heap.push (.tuple ([callkw25] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_wp : w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_spec := by
  unfold w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_content_py_build_body_fragments_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "build_body_fragments"
  qualname := "build_body_fragments"
  flags := 83886083
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 1
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Convert a line's text into styled content fragments.", k_1, k_2]
  names := #["tuple", "iter_display_chars", "THEME"]
  localsplusnames := #["buffer", "colors", "start_index", "theme"]
  instrs := #[{ op := .MAKE_CELL, arg := 3 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 2 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_DEREF, arg := 3 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 2 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_content_py_build_body_fragments_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_content_py_build_body_fragments_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[3]? = some arg3 →
    (3 < f.fast.size) →
    ((arg1 : Val) ≠ Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } → loadGlobal e "THEME" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 70 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 : Rt) (k_1 k_2 arg3 arg1 g1 fn3 g5 arg0 arg2 call7 call9 intr12 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_content_py_build_body_fragments_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (3 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } → loadGlobal e "tuple" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (g1) (.cls "tuple") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt2 with heap := (rt2).heap.push (.list ([] : List Val).toArray) }) = .ok fn3 rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "iter_display_chars" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0, arg1, arg2]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (methodParts (fn3) (rt8) = .ok none (rt8)) →
    (isFunction (fn3) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (call7) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ e, (virtualNext e (call9) (.null) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt2).heap.size) (rt11) = .ok intr12 rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (intr12) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg3 arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_content_py_build_body_fragments_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[3]? = some arg3 →
    (3 < f.fast.size) →
    ((arg1 : Val) = Val.none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg3)) } → loadGlobal e "tuple" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2)))

theorem w19o_Lib__pyrepl_content_py_build_body_fragments_wp : w19o_Lib__pyrepl_content_py_build_body_fragments_spec := by
  unfold w19o_Lib__pyrepl_content_py_build_body_fragments_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_reader_py_Reader_do_cmd_code (k_2 : Val) : Code :=
{
  name := "do_cmd"
  qualname := "Reader.do_cmd"
  flags := 218103811
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "`cmd` is a tuple of \"event_name\" and \"event\", which in the current\nimplementation is always just the \"buffer\" which happens to be a list\nof single-character strings.", .str "received command {cmd}", k_2]
  names := #["trace", "isinstance", "str", "commands", "get", "invalid_command", "type", "do", "after_command", "invalidation", "needs_screen_refresh", "is_cursor_only", "invalidate_cursor", "update_screen", "digit_arg", "last_command", "bool", "finish", "finished", "console"]
  localsplusnames := #["self", "cmd", "command_type", "command"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 51 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 41 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_reader_py_Reader_do_cmd_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_reader_py_Reader_do_cmd_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trace" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt5 rt7 rt9 rt11 rt13 rt15 rt17 rt19 rt21 rt23 rt25 : Rt) (k_2 g1 arg1 callkw4 g6 res8 g10 call12 g16 res18 g20 call22 : Val) (kw3 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_reader_py_Reader_do_cmd_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trace" r = .ok g1 { r with rt := rt2 }) →
    (kwNames (k_2) (rt2) = .ok kw3 (rt2)) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "received command {cmd}", arg1]) kw3 (rt2) = .ok callkw4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (Val.int 0) (rt7) = .ok res8 rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "str" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g6) (rt11) = .ok none (rt11)) →
    (isFunction (g6) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [res8, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call12) (rt13) = .ok false rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "isinstance" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (Val.int 0) (rt17) = .ok res18 rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "type" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g16) (rt21) = .ok none (rt21)) →
    (isFunction (g16) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [res18, g20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok false rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_reader_py_Reader_do_cmd_wp : w19o_Lib__pyrepl_reader_py_Reader_do_cmd_spec := by
  unfold w19o_Lib__pyrepl_reader_py_Reader_do_cmd_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_code (k_0 : Val) : Code :=
{
  name := "get_module_completions"
  qualname := "ReadlineAlikeReader.get_module_completions"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[k_0]
  names := #["stripcolor", "get_line", "config", "colorize_completions", "module_completer", "get_completions", "bool"]
  localsplusnames := #["self", "line", "colorize_completions", "result", "names", "values", "action"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .UNPACK_SEQUENCE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 69 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 70 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "stripcolor" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 rt14 rt16 rt18 rt22 rt24 rt27 : Rt) (k_0 g1 arg0 m4 self5 call6 call8 a11 a13 a15 a17 m19 self20 g21 call23 callkw26 : Val) (kw25 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "stripcolor" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (arg0) "get_line" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (methodParts (g1) (rt7) = .ok none (rt7)) →
    (isFunction (g1) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "config" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "colorize_completions" (rt10) = .ok a13 rt12) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "config" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.getAttr ctx (a15) "module_completer" (rt14) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "get_completions" (rt16) = .ok (m19, self20) rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "bool" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [a13]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (kwNames (k_0) (rt24) = .ok kw25 (rt24)) →
    (methodParts (m19) (rt24) = .ok none (rt24)) →
    (isFunction (m19) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [call8, call23]) kw25 (rt24) = .ok callkw26 rt27) →
    (rt27.pendingExc = .null) →
    (3 < f.fast.size) →
    ((callkw26 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_wp : w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_spec := by
  unfold w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_code : Code :=
{
  name := "_get_idxs"
  qualname := "_ReadlineWrapper._get_idxs"
  flags := 150994947
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1)]
  names := #["get_reader", "pos", "get_line_buffer", "range", "get_completer_delims"]
  localsplusnames := #["self", "start", "cursor", "buf", "i"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .STORE_FAST_STORE_FAST, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_BACKWARD, arg := 39 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_reader" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt12 rt14 rt16 rt18 rt21 rt22 : Rt) (arg0 m2 self3 call4 a7 m9 self10 call11 g13 res15 call17 it19 idx20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "get_reader" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call4) "pos" (rt5) = .ok a7 rt6) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "get_line_buffer" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) []) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "range" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.binaryOp ctx 10 (a7) (Val.int 1) (rt14) = .ok res15 rt16) →
    (methodParts (g13) (rt16) = .ok none (rt16)) →
    (isFunction (g13) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [res15, .int (-1), .int (-1)]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call17) : RM (List Val)) (rt18) = .ok [it19, idx20] rt21) →
    (∀ e, (virtualNext e (it19) (idx20) : RM (Option (Val × Val))) (rt21) = .ok none rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.ref (rt22).heap.size) { { rt22 with heap := (rt22).heap.push (.tuple ([a7, a7] : List Val).toArray) } with pyRecursionRemaining := ({ rt22 with heap := (rt22).heap.push (.tuple ([a7, a7] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_wp : w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_spec := by
  unfold w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_readline_py__make_stub_code (k_0 : Val) (k_1 : Val) : Code :=
{
  name := "_make_stub"
  qualname := "_make_stub"
  flags := 16777219
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 1
  nfreevars := 0
  stacksize := 3
  consts := #[k_0, k_1]
  names := #["__name__", "globals"]
  localsplusnames := #["_name", "_ret", "stub"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 16 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_DEREF, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_readline_py__make_stub_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt10 : Rt) (k_0 k_1 arg0 fn1 fn3 dv7 ev9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_readline_py__make_stub_code k_0 k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok fn1 rt2) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    ((setFuncAttrBody 16 (fn1) (fn3) : RM Unit) (rt5) = .ok () rt6) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt6) = .ok dv7 rt8) →
    ((dv7 : Val) ≠ Val.null) →
    (∀ ctx, om.setAttr ctx (fn3) "__name__" (dv7) (rt8) = .error (.exc ev9) rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .error (.exc (ev9)) (excFinalRt P { f with instrPtr := 14 } (ev9) (rt10))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt6 rt8 rt9 rt11 rt13 rt15 rt16 : Rt) (k_0 k_1 arg0 fn1 fn3 dv7 g10 call12 dv14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_readline_py__make_stub_code k_0 k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) = .ok fn1 rt2) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ rt2 with heap := (rt2).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn3 rt4) →
    ((setFuncAttrBody 8 (.ref (rt2).heap.size) (fn3) : RM Unit) (rt4) = .ok () rt5) →
    ((setFuncAttrBody 16 (fn1) (fn3) : RM Unit) (rt5) = .ok () rt6) →
    (2 < f.fast.size) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt6) = .ok dv7 rt8) →
    ((dv7 : Val) ≠ Val.null) →
    (∀ ctx, om.setAttr ctx (fn3) "__name__" (dv7) (rt8) = .ok () rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "globals" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (g10) (rt11) = .ok none (rt11)) →
    (isFunction (g10) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g10) (withSelf (.null) []) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (cellGet (Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) (rt13) = .ok dv14 rt15) →
    ((dv14 : Val) ≠ Val.null) →
    (∀ ctx, om.setItem ctx (call12) (dv14) (fn3) (rt15) = .ok () rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_readline_py__make_stub_wp : w19o_Lib__pyrepl_readline_py__make_stub_spec := by
  unfold w19o_Lib__pyrepl_readline_py__make_stub_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_code (k_0 : Val) : Code :=
{
  name := "_controls_require_cursor_resync"
  qualname := "_controls_require_cursor_resync"
  flags := 16777219
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[k_0]
  names := #["any"]
  localsplusnames := #["controls"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 4 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .FOR_ITER, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "any" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt7 : Rt) (k_0 g1 fn3 arg0 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "any" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (g1) (.builtin "any") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt2) = .ok fn3 rt4) →
    (methodParts (fn3) (rt4) = .ok none (rt4)) →
    (isFunction (fn3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg0) []) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e, (virtualNext e (call5) (.null) : RM (Option (Val × Val))) (rt6) = .ok none rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.bool false) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt9 rt11 : Rt) (k_0 g1 fn3 arg0 call5 item7 idx8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "any" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (g1) (.builtin "any") then 1 else 0) ^^^ 0) != 0)) = true) →
    ((makeFuncBody P f.globals f.builtins (k_0) : RM Val) (rt2) = .ok fn3 rt4) →
    (methodParts (fn3) (rt4) = .ok none (rt4)) →
    (isFunction (fn3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (fn3) (withSelf (arg0) []) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e, (virtualNext e (call5) (.null) : RM (Option (Val × Val))) (rt6) = .ok (some (item7, idx8)) rt9) →
    (∀ ctx, om.isTrue ctx (item7) (rt9) = .ok true rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.bool true) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_wp : w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_spec := by
  unfold w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_trace_py_trace_code : Code :=
{
  name := "trace"
  qualname := "trace"
  flags := 16777231
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none, .str "\n"]
  names := #["trace_file", "format", "write", "flush"]
  localsplusnames := #["line", "k", "kw"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_trace_py_trace_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_trace_py_trace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trace_file" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (g1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_trace_py_trace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trace_file" r = .ok g1 { r with rt := rt2 }) →
    ((g1 : Val) = Val.none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt13 rt15 rt17 rt18 rt22 : Rt) (g1 arg1 arg2 g7 m10 self11 arg0 res12 call14 g16 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_trace_py_trace_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "trace_file" r = .ok g1 { r with rt := rt2 }) →
    ((g1 : Val) ≠ Val.none) →
    (∀ ctx, om.isTrue ctx (arg1) (rt2) = .ok false rt4) →
    (∀ ctx, om.isTrue ctx (arg2) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "trace_file" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getMethod ctx (g7) "write" (rt8) = .ok (m10, self11) rt9) →
    (∀ ctx, om.binaryOp ctx 0 (arg0) (.str "\n") (rt9) = .ok res12 rt13) →
    (methodParts (m10) (rt13) = .ok none (rt13)) →
    (isFunction (m10) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [res12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "trace_file" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getMethod ctx (g16) "flush" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_trace_py_trace_wp : w19o_Lib__pyrepl_trace_py_trace_spec := by
  unfold w19o_Lib__pyrepl_trace_py_trace_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_code (k_1 : Val) : Code :=
{
  name := "get_terminal_keycodes"
  qualname := "get_terminal_keycodes"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "\nGenerates a dictionary mapping terminal keycodes to human-readable names.\n", k_1]
  names := #["TERMINAL_KEYNAMES", "items", "get", "trace", "locals", "update", "CTRL_ARROW_KEYCODES"]
  localsplusnames := #["ti", "keycodes", "key", "terminal_code", "keycode"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 56 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (k_1 mp1 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "TERMINAL_KEYNAMES" r = .error (.exc ev4) { r with rt := rt5 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt6 rt10 rt13 rt14 rt15 rt19 rt21 : Rt) (k_1 mp1 g4 m7 self8 call9 it11 idx12 m16 self17 g18 call20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "TERMINAL_KEYNAMES" r = .ok g4 { r with rt := rt5 }) →
    (∀ ctx, om.getMethod ctx (g4) "items" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call9) : RM (List Val)) (rt10) = .ok [it11, idx12] rt13) →
    (∀ e, (virtualNext e (it11) (idx12) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    (∀ ctx, om.getMethod ctx (mp1) "update" (rt14) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "CTRL_ARROW_KEYCODES" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (mp1) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_wp : w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_spec := by
  unfold w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_curses_textpad_py_Textbox__char_at_code : Code :=
{
  name := "_char_at"
  qualname := "Textbox._char_at"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (1), .str "replace"]
  names := #["win", "instr", "decode", "encoding"]
  localsplusnames := #["self", "yx"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LIST_APPEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_curses_textpad_py_Textbox__char_at_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_curses_textpad_py_Textbox__char_at_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "win" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 rt8 rt10 rt11 rt14 rt16 rt19 : Rt) (arg0 a2 a4 arg1 intr7 callex9 m12 self13 a15 a17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_curses_textpad_py_Textbox__char_at_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "win" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "instr" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.listExtend ctx (.ref (rt3).heap.size) (arg1) ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    ((listAppend (.ref (rt3).heap.size) (Val.int 1) : RM Unit) (rt5) = .ok () rt6) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt3).heap.size) (rt6) = .ok intr7 rt8) →
    ((isExactTuple (intr7) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (a4) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (a4) (intr7) (.null) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callex9) "decode" (rt10) = .ok (m12, self13) rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "win" (rt11) = .ok a15 rt14) →
    (∀ ctx, om.getAttr ctx (a15) "encoding" (rt14) = .ok a17 rt16) →
    (methodParts (m12) (rt16) = .ok none (rt16)) →
    (isFunction (m12) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [a17, .str "replace"]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w19o_Lib_curses_textpad_py_Textbox__char_at_wp : w19o_Lib_curses_textpad_py_Textbox__char_at_spec := by
  unfold w19o_Lib_curses_textpad_py_Textbox__char_at_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_curses_textpad_py_Textbox__cell_at_code : Code :=
{
  name := "_cell_at"
  qualname := "Textbox._cell_at"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1)]
  names := #["win", "instr", "inch", "curses", "A_ATTRIBUTES"]
  localsplusnames := #["self", "yx"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LIST_EXTEND, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LIST_APPEND, arg := 1 }, { op := .CALL_INTRINSIC_1, arg := 6 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_curses_textpad_py_Textbox__cell_at_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_curses_textpad_py_Textbox__cell_at_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "win" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt6 rt8 rt10 rt12 rt13 rt15 rt18 rt20 rt21 rt24 rt26 : Rt) (arg0 a2 a4 arg1 intr7 callex9 res11 a14 a16 callex17 g19 a22 res23 res25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_curses_textpad_py_Textbox__cell_at_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "win" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "instr" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.listExtend ctx (.ref (rt3).heap.size) (arg1) ({ rt3 with heap := (rt3).heap.push (.list ([] : List Val).toArray) }) = .ok () rt5) →
    ((listAppend (.ref (rt3).heap.size) (Val.int 1) : RM Unit) (rt5) = .ok () rt6) →
    (∀ ctx fr, om.intrinsic1 ctx fr 6 (.ref (rt3).heap.size) (rt6) = .ok intr7 rt8) →
    ((isExactTuple (intr7) : RM Bool) (rt8) = .ok true (rt8)) →
    ((isFunction (a4) : RM Bool) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.callDict ctx (a4) (intr7) (.null) (rt8) = .ok callex9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 26 (callex9) (Val.int 0) (rt10) = .ok res11 rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "win" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "inch" (rt13) = .ok a16 rt15) →
    ((isExactTuple (arg1) : RM Bool) (rt15) = .ok true (rt15)) →
    ((isFunction (a16) : RM Bool) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.callDict ctx (a16) (arg1) (.null) (rt15) = .ok callex17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "curses" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (g19) "A_ATTRIBUTES" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.binaryOp ctx 1 (callex17) (a22) (rt21) = .ok res23 rt24) →
    (∀ ctx, om.binaryOp ctx 7 (res11) (res23) (rt24) = .ok res25 rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (res25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w19o_Lib_curses_textpad_py_Textbox__cell_at_wp : w19o_Lib_curses_textpad_py_Textbox__cell_at_spec := by
  unfold w19o_Lib_curses_textpad_py_Textbox__cell_at_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_curses_textpad_py_Textbox_edit_code : Code :=
{
  name := "edit"
  qualname := "Textbox.edit"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Edit in the widget window and collect the results."]
  names := #["win", "getch", "do_command", "refresh", "gather"]
  localsplusnames := #["self", "validate", "ch"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 121 }, { op := .CACHE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_curses_textpad_py_Textbox_edit_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_curses_textpad_py_Textbox_edit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "win" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt11 rt12 rt16 rt18 rt19 rt23 : Rt) (arg0 a2 m4 self5 call6 arg1 m13 self14 call15 m20 self21 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_curses_textpad_py_Textbox_edit_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "win" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "getch" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg1) (rt7) = .ok false rt9) →
    (∀ ctx, om.isTrue ctx (call6) (rt9) = .ok true rt11) →
    (∀ ctx, om.getMethod ctx (arg0) "do_command" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [call6]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    (∀ ctx, om.getMethod ctx (arg0) "gather" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) []) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call22) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w19o_Lib_curses_textpad_py_Textbox_edit_wp : w19o_Lib_curses_textpad_py_Textbox_edit_spec := by
  unfold w19o_Lib_curses_textpad_py_Textbox_edit_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_calltip_py_get_entity_code : Code :=
{
  name := "get_entity"
  qualname := "get_entity"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return the object corresponding to expression evaluated\nin a namespace spanning sys.modules and __main.dict__.\n"]
  names := #["sys", "modules", "__main__", "__dict__", "eval", "BaseException"]
  localsplusnames := #["expression", "namespace"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DICT_UPDATE, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .DICT_UPDATE, arg := 1 }, { op := .STORE_FAST, arg := 1 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[173, 10, 58, 0, 186, 11, 65, 9, 3, 193, 8, 1, 65, 9, 3]
}

def w19o_Lib_idlelib_calltip_py_get_entity_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_calltip_py_get_entity_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt10 rt12 rt13 rt15 rt17 rt19 : Rt) (arg0 mp3 g6 a9 g11 a14 g16 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_calltip_py_get_entity_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (mkDict (rt2) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "sys" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "modules" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.dictUpdate ctx (mp3) (a9) (rt8) = .ok () rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "__main__" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "__dict__" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.dictUpdate ctx (mp3) (a14) (rt13) = .ok () rt15) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "eval" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g16) (rt17) = .ok none (rt17)) →
    (isFunction (g16) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [arg0, mp3]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (call18) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_calltip_py_get_entity_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.isTrue ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w19o_Lib_idlelib_calltip_py_get_entity_wp : w19o_Lib_idlelib_calltip_py_get_entity_spec := by
  unfold w19o_Lib_idlelib_calltip_py_get_entity_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_code : Code :=
{
  name := "config_colors"
  qualname := "ColorDelegator.config_colors"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Configure text widget tags with colors from tagdefs.", .str "sel"]
  names := #["tagdefs", "items", "tag_configure", "tag_raise"]
  localsplusnames := #["self", "tag", "cnf"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .DICT_MERGE, arg := 1 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tagdefs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt10 rt11 rt12 rt16 : Rt) (arg0 a2 m4 self5 call6 it8 idx9 m13 self14 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tagdefs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "items" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok none rt11) →
    (∀ ctx, om.getMethod ctx (arg0) "tag_raise" (rt11) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [.str "sel"]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt10 rt13 rt16 rt17 rt20 rt21 rt22 rt24 rt25 rt26 rt30 : Rt) (arg0 a2 m4 self5 call6 it8 idx9 item11 idx12 u14 u15 a18 mp19 callex23 m27 self28 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tagdefs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "items" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call6) : RM (List Val)) (rt7) = .ok [it8, idx9] rt10) →
    (∀ e, (virtualNext e (it8) (idx9) : RM (Option (Val × Val))) (rt10) = .ok (some (item11, idx12)) rt13) →
    (∀ ctx, (unpackIterable om ctx (item11) 2 none : RM (List Val)) (rt13) = .ok [u14, u15] rt16) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "tag_configure" (rt16) = .ok a18 rt17) →
    (mkDict ({ rt17 with heap := (rt17).heap.push (.tuple ([u14] : List Val).toArray) }) = .ok mp19 rt20) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp19) : RM Unit) (rt20) = .ok () rt21) →
    (∀ ctx, om.dictMerge ctx (mp19) (u15) (rt21) = .ok none rt22) →
    ((isExactTuple (.ref (rt17).heap.size) : RM Bool) (rt22) = .ok true (rt22)) →
    ((isFunction (a18) : RM Bool) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.callDict ctx (a18) (.ref (rt17).heap.size) (mp19) (rt22) = .ok callex23 rt24) →
    (rt24.pendingExc = .null) →
    ((rt24).pendingExc = .null) →
    (∀ e, (virtualNext e (it8) (idx12) : RM (Option (Val × Val))) (rt24) = .ok none rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "tag_raise" (rt25) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "sel"]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_wp : w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_spec := by
  unfold w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_code (k_1 : Val) : Code :=
{
  name := "RemoveKeyBindNames"
  qualname := "IdleConf.RemoveKeyBindNames"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return extnNameList with keybinding section names removed.", k_1]
  names := #["endswith"]
  localsplusnames := #["self", "extnNameList", "n"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_FAST_AND_CLEAR, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 34 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[133, 37, 45, 4]
}

def w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 arg1 arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { tracebackHere P { f with instrPtr := 7 } (ev1) (rt2) with pyRecursionRemaining := (tracebackHere P { f with instrPtr := 7 } (ev1) (rt2)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (k_1 arg1 arg2 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt7 rt11 rt13 rt14 : Rt) (k_1 arg1 arg2 it1 idx2 item4 idx5 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e c, (getIterStack e c (arg1) : RM (List Val)) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item4) "endswith" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [k_1]) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call10) (rt11) = .ok true rt13) →
    ((rt13).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt13) = .ok none rt14) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_wp : w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_spec := by
  unfold w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_code (k_2 : Val) : Code :=
{
  name := "file_load_error_message"
  qualname := "IdleConf.file_load_error_message"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Return a warning about invalid config files, or None.", .str "\n", k_2, .str "The following IDLE configuration files could not be read.  They were renamed by appending \".bad\", and default settings are used instead:\n\n"]
  names := #["file_load_errors", "join"]
  localsplusnames := #["self", "files"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "file_load_errors" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt10 rt13 rt15 rt17 : Rt) (k_2 arg0 a2 m6 self7 fn8 a11 call12 call14 res16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "file_load_errors" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getMethod ctx (.str "\n") "join" (rt4) = .ok (m6, self7) rt5) →
    ((makeFuncBody P f.globals f.builtins (k_2) : RM Val) (rt5) = .ok fn8 rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "file_load_errors" (rt9) = .ok a11 rt10) →
    (methodParts (fn8) (rt10) = .ok none (rt10)) →
    (isFunction (fn8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (fn8) (withSelf (a11) []) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (methodParts (m6) (rt13) = .ok none (rt13)) →
    (isFunction (m6) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [call12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.binaryOp ctx 0 (.str "The following IDLE configuration files could not be read.  They were renamed by appending \".bad\", and default settings are used instead:\n\n") (call14) (rt15) = .ok res16 rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (res16) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (k_2 arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "file_load_errors" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_wp : w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_spec := by
  unfold w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_code (k_1 : Val) (k_3 : Val) : Code :=
{
  name := "bind_ok"
  qualname := "GetKeysFrame.bind_ok"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Return True if Tcl accepts the new keys else show message.", k_1, .str "The entered key sequence is not accepted.\n\nError: ", k_3]
  names := #["bind", "unbind", "TclError", "showerror", "keyerror_title"]
  localsplusnames := #["self", "keys", "binding", "err"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST, arg := 3 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL_KW, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .DELETE_FAST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 3 }, { op := .DELETE_FAST, arg := 3 }, { op := .RERAISE, arg := 1 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 19, 41, 0, 169, 11, 65, 32, 3, 180, 33, 65, 27, 3, 193, 27, 5, 65, 32, 3]
}

def w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 : Rt) (k_1 k_3 arg0 m2 self3 arg1 fn4 call6 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "bind" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) (rt1) = .ok fn4 rt5) →
    (methodParts (m2) (rt5) = .ok none (rt5)) →
    (isFunction (m2) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, fn4]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "unbind" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg1, call6]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.bool true) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt11 rt14 rt17 : Rt) (k_1 k_3 arg0 ev1 g3 m9 self10 a12 fmt13 callkw16 : Val) (kw15 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "bind" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "showerror" (rt7) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "keyerror_title" (rt8) = .ok a12 rt11) →
    (∀ sv, (ev1 : Val) ≠ Val.str sv) →
    (∀ ctx, om.format ctx (ev1) .null (rt11) = .ok fmt13 rt14) →
    (kwNames (k_3) (rt14) = .ok kw15 (rt14)) →
    (methodParts (m9) (rt14) = .ok none (rt14)) →
    (isFunction (m9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, arg0, .str (String.join (([Val.str "The entered key sequence is not accepted.\n\nError: ", fmt13] : List Val).map fun | Val.str sv => sv | _ => ""))]) kw15 (rt14) = .ok callkw16 rt17) →
    (rt17.pendingExc = .null) →
    (3 < f.fast.size) →
    (((.none : Val) == Val.null) = false) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.bool false) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt17) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt17)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_1 k_3 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_code k_1 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "bind" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TclError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_wp : w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_spec := by
  unfold w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_code : Code :=
{
  name := "save_all_changed_extensions"
  qualname := "ExtPage.save_all_changed_extensions"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Save configuration changes to the user config file.\n\nAttributes accessed:\n    extensions\n\nMethods:\n    set_extension_value\n"]
  names := #["extensions", "set_extension_value", "ext_userCfg", "Save"]
  localsplusnames := #["self", "has_changes", "ext_name", "options", "opt"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 59 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 3 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_BACKWARD, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .JUMP_BACKWARD, arg := 61 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "extensions" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 : Rt) (arg0 a2 it3 idx4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "extensions" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    (∀ ctx, om.isTrue ctx (.bool false) (rt6) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt9 rt11 rt15 : Rt) (arg0 a2 it3 idx4 a10 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "extensions" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ e c, (getIterStack e c (a2) : RM (List Val)) (rt1) = .ok [it3, idx4] rt5) →
    (∀ e, (virtualNext e (it3) (idx4) : RM (Option (Val × Val))) (rt5) = .ok none rt6) →
    (∀ ctx, om.isTrue ctx (.bool false) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "ext_userCfg" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "Save" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) []) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_wp : w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_spec := by
  unfold w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_code (k_1 : Val) : Code :=
{
  name := "make_callback"
  qualname := "VarTrace.make_callback"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 2
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Return default callback function to add values to changes instance.", k_1]
  names := #[]
  localsplusnames := #["var", "config", "default_callback"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .MAKE_CELL, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 : Rt) (k_1 arg0 arg1 fn1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    (1 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) } with heap := ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }).heap.push (.tuple ([Val.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size, Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }) with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.cell (arg1)) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (fn1) { rt3 with pyRecursionRemaining := (rt3).pyRecursionRemaining + 1 }

theorem w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_wp : w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_spec := by
  unfold w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_spec
  intros
  bytecode_wp_v3


def w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_code (k_1 : Val) : Code :=
{
  name := "GetSubList"
  qualname := "ObjectTreeItem.GetSubList"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str " =", k_1]
  names := #["dir", "object", "getattr", "AttributeError", "make_objecttreeitem", "str", "append"]
  localsplusnames := #["self", "keys", "sublist", "key", "value", "item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 86 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 1 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 106 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[160, 22, 65, 56, 4, 193, 56, 11, 66, 7, 7, 194, 6, 1, 66, 7, 7]
}

def w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt9 rt10 : Rt) (k_1 g1 arg0 a4 call5 it7 idx8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "object" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (1 < f.fast.size) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (call5) : RM (List Val)) ({ rt6 with heap := (rt6).heap.push (.list ([] : List Val).toArray) }) = .ok [it7, idx8] rt9) →
    (∀ e, (virtualNext e (it7) (idx8) : RM (Option (Val × Val))) (rt9) = .ok none rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.ref (rt6).heap.size) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_wp : w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_spec := by
  unfold w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_spec
  exact ⟨by intros; bytecode_wp_v3,
   by intros; bytecode_wp_v3⟩


def w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_code (k_1 : Val) : Code :=
{
  name := "_extra_help_callback"
  qualname := "EditorWindow._extra_help_callback"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 1
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return a callback that loads resource (file or web page).", k_1]
  names := #[]
  localsplusnames := #["self", "resource", "display_extra_help"]
  instrs := #[{ op := .MAKE_CELL, arg := 0 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .MAKE_FUNCTION, arg := 0 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 8 }, { op := .SET_FUNCTION_ATTRIBUTE, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 : Rt) (k_1 arg0 arg1 fn1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (0 < f.fast.size) →
    ((makeFuncBody P f.globals f.builtins (k_1) : RM Val) ({ { { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([arg1] : List Val).toArray) } with heap := ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([arg1] : List Val).toArray) }).heap.push (.tuple ([Val.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size] : List Val).toArray) }) = .ok fn1 rt2) →
    ((setFuncAttrBody 8 (.ref ({ { ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) } with heap := ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.push (.tuple ([arg1] : List Val).toArray) }).heap.size) (fn1) : RM Unit) (rt2) = .ok () rt3) →
    ((setFuncAttrBody 1 (.ref ({ ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.cell (arg0)) }).heap.size) (fn1) : RM Unit) (rt3) = .ok () rt4) →
    (2 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (fn1) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }

theorem w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_wp : w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_spec := by
  unfold w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_spec
  intros
  bytecode_wp_v3


def entries : List Entry := [
  { id := "bytecode-wp-w19o-Lib-unittest-mock-py--patch-copy"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch.copy"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=4203746a896df124)."
    source := "Lib/unittest/mock.py:_patch.copy"
    status := .proven
    prop := ``w19o_Lib_unittest_mock_py__patch_copy_spec
    thm := some ``w19o_Lib_unittest_mock_py__patch_copy_wp },
  { id := "bytecode-wp-w19o-Lib-unittest-mock-py--patch-dict-decorate-callable"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch_dict.decorate_callable"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=d2836fec7b45fe48)."
    source := "Lib/unittest/mock.py:_patch_dict.decorate_callable"
    status := .proven
    prop := ``w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_spec
    thm := some ``w19o_Lib_unittest_mock_py__patch_dict_decorate_callable_wp },
  { id := "bytecode-wp-w19o-Lib-unittest-mock-py--patch-dict-decorate-async-callable"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch_dict.decorate_async_callable"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=d2836fec7b45fe48)."
    source := "Lib/unittest/mock.py:_patch_dict.decorate_async_callable"
    status := .proven
    prop := ``w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_spec
    thm := some ``w19o_Lib_unittest_mock_py__patch_dict_decorate_async_callable_wp },
  { id := "bytecode-wp-w19o-Lib-unittest-mock-py--get-method"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_get_method"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=49a0483fbed03b53)."
    source := "Lib/unittest/mock.py:_get_method"
    status := .proven
    prop := ``w19o_Lib_unittest_mock_py__get_method_spec
    thm := some ``w19o_Lib_unittest_mock_py__get_method_wp },
  { id := "bytecode-wp-w19o-Lib-unittest-result-py-TestResult-addUnexpectedSuccess"
    pyFile := "Lib/unittest/result.py"
    pyFns := ["TestResult.addUnexpectedSuccess"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0963dbb5ece9839d)."
    source := "Lib/unittest/result.py:TestResult.addUnexpectedSuccess"
    status := .proven
    prop := ``w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_spec
    thm := some ``w19o_Lib_unittest_result_py_TestResult_addUnexpectedSuccess_wp },
  { id := "bytecode-wp-w19o-Lib-urllib-request-py-Request-header-items"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["Request.header_items"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=06e201e51867fe87)."
    source := "Lib/urllib/request.py:Request.header_items"
    status := .proven
    prop := ``w19o_Lib_urllib_request_py_Request_header_items_spec
    thm := some ``w19o_Lib_urllib_request_py_Request_header_items_wp },
  { id := "bytecode-wp-w19o-Lib-xml-dom-pulldom-py-DOMEventStream-clear"
    pyFile := "Lib/xml/dom/pulldom.py"
    pyFns := ["DOMEventStream.clear"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=1e0ebdcadbd89921)."
    source := "Lib/xml/dom/pulldom.py:DOMEventStream.clear"
    status := .proven
    prop := ``w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_spec
    thm := some ``w19o_Lib_xml_dom_pulldom_py_DOMEventStream_clear_wp },
  { id := "bytecode-wp-w19o-Lib-xml-etree-ElementPath-py-prepare-star"
    pyFile := "Lib/xml/etree/ElementPath.py"
    pyFns := ["prepare_star"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 1 paths, sha256=961205c075a9cfdf)."
    source := "Lib/xml/etree/ElementPath.py:prepare_star"
    status := .proven
    prop := ``w19o_Lib_xml_etree_ElementPath_py_prepare_star_spec
    thm := some ``w19o_Lib_xml_etree_ElementPath_py_prepare_star_wp },
  { id := "bytecode-wp-w19o-Lib-xml-etree-ElementPath-py-prepare-self"
    pyFile := "Lib/xml/etree/ElementPath.py"
    pyFns := ["prepare_self"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=961205c075a9cfdf)."
    source := "Lib/xml/etree/ElementPath.py:prepare_self"
    status := .proven
    prop := ``w19o_Lib_xml_etree_ElementPath_py_prepare_self_spec
    thm := some ``w19o_Lib_xml_etree_ElementPath_py_prepare_self_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-completing-reader-py-CompletingReader-get-screen-overlays"
    pyFile := "Lib/_pyrepl/completing_reader.py"
    pyFns := ["CompletingReader.get_screen_overlays"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 3 paths, sha256=3b71bf8f82bebee5)."
    source := "Lib/_pyrepl/completing_reader.py:CompletingReader.get_screen_overlays"
    status := .proven
    prop := ``w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_spec
    thm := some ``w19o_Lib__pyrepl_completing_reader_py_CompletingReader_get_screen_overlays_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-content-py-build-body-fragments"
    pyFile := "Lib/_pyrepl/content.py"
    pyFns := ["build_body_fragments"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=968e78168dce4eb9)."
    source := "Lib/_pyrepl/content.py:build_body_fragments"
    status := .proven
    prop := ``w19o_Lib__pyrepl_content_py_build_body_fragments_spec
    thm := some ``w19o_Lib__pyrepl_content_py_build_body_fragments_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-reader-py-Reader-do-cmd"
    pyFile := "Lib/_pyrepl/reader.py"
    pyFns := ["Reader.do_cmd"]
    statement := "Certified bytecode WP with E37 blind external spec (9/11 non-trivial mutants killed, 2 paths, sha256=614ee5bd93165e2f)."
    source := "Lib/_pyrepl/reader.py:Reader.do_cmd"
    status := .proven
    prop := ``w19o_Lib__pyrepl_reader_py_Reader_do_cmd_spec
    thm := some ``w19o_Lib__pyrepl_reader_py_Reader_do_cmd_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-readline-py-ReadlineAlikeReader-get-module-completions"
    pyFile := "Lib/_pyrepl/readline.py"
    pyFns := ["ReadlineAlikeReader.get_module_completions"]
    statement := "Certified bytecode WP with E37 blind external spec (3/5 non-trivial mutants killed, 2 paths, sha256=1b51fb94409ce060)."
    source := "Lib/_pyrepl/readline.py:ReadlineAlikeReader.get_module_completions"
    status := .proven
    prop := ``w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_spec
    thm := some ``w19o_Lib__pyrepl_readline_py_ReadlineAlikeReader_get_module_completions_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-readline-py--ReadlineWrapper--get-idxs"
    pyFile := "Lib/_pyrepl/readline.py"
    pyFns := ["_ReadlineWrapper._get_idxs"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 2 paths, sha256=9ad0e0cd0f752dde)."
    source := "Lib/_pyrepl/readline.py:_ReadlineWrapper._get_idxs"
    status := .proven
    prop := ``w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_spec
    thm := some ``w19o_Lib__pyrepl_readline_py__ReadlineWrapper__get_idxs_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-readline-py--make-stub"
    pyFile := "Lib/_pyrepl/readline.py"
    pyFns := ["_make_stub"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 2 paths, sha256=53b96dd3b623833f)."
    source := "Lib/_pyrepl/readline.py:_make_stub"
    status := .proven
    prop := ``w19o_Lib__pyrepl_readline_py__make_stub_spec
    thm := some ``w19o_Lib__pyrepl_readline_py__make_stub_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-render-py--controls-require-cursor-resync"
    pyFile := "Lib/_pyrepl/render.py"
    pyFns := ["_controls_require_cursor_resync"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=9e13c05d85f3e34f)."
    source := "Lib/_pyrepl/render.py:_controls_require_cursor_resync"
    status := .proven
    prop := ``w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_spec
    thm := some ``w19o_Lib__pyrepl_render_py__controls_require_cursor_resync_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-trace-py-trace"
    pyFile := "Lib/_pyrepl/trace.py"
    pyFns := ["trace"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=e6d5322c9ca5851d)."
    source := "Lib/_pyrepl/trace.py:trace"
    status := .proven
    prop := ``w19o_Lib__pyrepl_trace_py_trace_spec
    thm := some ``w19o_Lib__pyrepl_trace_py_trace_wp },
  { id := "bytecode-wp-w19o-Lib--pyrepl-unix-eventqueue-py-get-terminal-keycodes"
    pyFile := "Lib/_pyrepl/unix_eventqueue.py"
    pyFns := ["get_terminal_keycodes"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=11fcd33157315089)."
    source := "Lib/_pyrepl/unix_eventqueue.py:get_terminal_keycodes"
    status := .proven
    prop := ``w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_spec
    thm := some ``w19o_Lib__pyrepl_unix_eventqueue_py_get_terminal_keycodes_wp },
  { id := "bytecode-wp-w19o-Lib-curses-textpad-py-Textbox--char-at"
    pyFile := "Lib/curses/textpad.py"
    pyFns := ["Textbox._char_at"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=d39336f6f6d9f6a0)."
    source := "Lib/curses/textpad.py:Textbox._char_at"
    status := .proven
    prop := ``w19o_Lib_curses_textpad_py_Textbox__char_at_spec
    thm := some ``w19o_Lib_curses_textpad_py_Textbox__char_at_wp },
  { id := "bytecode-wp-w19o-Lib-curses-textpad-py-Textbox--cell-at"
    pyFile := "Lib/curses/textpad.py"
    pyFns := ["Textbox._cell_at"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 2 paths, sha256=3118cf8d168cbf30)."
    source := "Lib/curses/textpad.py:Textbox._cell_at"
    status := .proven
    prop := ``w19o_Lib_curses_textpad_py_Textbox__cell_at_spec
    thm := some ``w19o_Lib_curses_textpad_py_Textbox__cell_at_wp },
  { id := "bytecode-wp-w19o-Lib-curses-textpad-py-Textbox-edit"
    pyFile := "Lib/curses/textpad.py"
    pyFns := ["Textbox.edit"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 2 paths, sha256=2bc4abd457017aaf)."
    source := "Lib/curses/textpad.py:Textbox.edit"
    status := .proven
    prop := ``w19o_Lib_curses_textpad_py_Textbox_edit_spec
    thm := some ``w19o_Lib_curses_textpad_py_Textbox_edit_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-calltip-py-get-entity"
    pyFile := "Lib/idlelib/calltip.py"
    pyFns := ["get_entity"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=ce53ff6406773136)."
    source := "Lib/idlelib/calltip.py:get_entity"
    status := .proven
    prop := ``w19o_Lib_idlelib_calltip_py_get_entity_spec
    thm := some ``w19o_Lib_idlelib_calltip_py_get_entity_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-colorizer-py-ColorDelegator-config-colors"
    pyFile := "Lib/idlelib/colorizer.py"
    pyFns := ["ColorDelegator.config_colors"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=eeaeb28a20fc9b9b)."
    source := "Lib/idlelib/colorizer.py:ColorDelegator.config_colors"
    status := .proven
    prop := ``w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_spec
    thm := some ``w19o_Lib_idlelib_colorizer_py_ColorDelegator_config_colors_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-config-py-IdleConf-RemoveKeyBindNames"
    pyFile := "Lib/idlelib/config.py"
    pyFns := ["IdleConf.RemoveKeyBindNames"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=f205ba023ca77fbe)."
    source := "Lib/idlelib/config.py:IdleConf.RemoveKeyBindNames"
    status := .proven
    prop := ``w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_spec
    thm := some ``w19o_Lib_idlelib_config_py_IdleConf_RemoveKeyBindNames_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-config-py-IdleConf-file-load-error-message"
    pyFile := "Lib/idlelib/config.py"
    pyFns := ["IdleConf.file_load_error_message"]
    statement := "Certified bytecode WP with E37 blind external spec (4/8 non-trivial mutants killed, 3 paths, sha256=9561038dd35bcbe6)."
    source := "Lib/idlelib/config.py:IdleConf.file_load_error_message"
    status := .proven
    prop := ``w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_spec
    thm := some ``w19o_Lib_idlelib_config_py_IdleConf_file_load_error_message_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-config-key-py-GetKeysFrame-bind-ok"
    pyFile := "Lib/idlelib/config_key.py"
    pyFns := ["GetKeysFrame.bind_ok"]
    statement := "Certified bytecode WP with E37 blind external spec (2/3 non-trivial mutants killed, 3 paths, sha256=8b1baf631c568e22)."
    source := "Lib/idlelib/config_key.py:GetKeysFrame.bind_ok"
    status := .proven
    prop := ``w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_spec
    thm := some ``w19o_Lib_idlelib_config_key_py_GetKeysFrame_bind_ok_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-configdialog-py-ExtPage-save-all-changed-extensions"
    pyFile := "Lib/idlelib/configdialog.py"
    pyFns := ["ExtPage.save_all_changed_extensions"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=9cd942a84d3d1d7b)."
    source := "Lib/idlelib/configdialog.py:ExtPage.save_all_changed_extensions"
    status := .proven
    prop := ``w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_spec
    thm := some ``w19o_Lib_idlelib_configdialog_py_ExtPage_save_all_changed_extensions_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-configdialog-py-VarTrace-make-callback"
    pyFile := "Lib/idlelib/configdialog.py"
    pyFns := ["VarTrace.make_callback"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 1 paths, sha256=0a54365ed97c8720)."
    source := "Lib/idlelib/configdialog.py:VarTrace.make_callback"
    status := .proven
    prop := ``w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_spec
    thm := some ``w19o_Lib_idlelib_configdialog_py_VarTrace_make_callback_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-debugobj-py-ObjectTreeItem-GetSubList"
    pyFile := "Lib/idlelib/debugobj.py"
    pyFns := ["ObjectTreeItem.GetSubList"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=2e98193c3465bcb2)."
    source := "Lib/idlelib/debugobj.py:ObjectTreeItem.GetSubList"
    status := .proven
    prop := ``w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_spec
    thm := some ``w19o_Lib_idlelib_debugobj_py_ObjectTreeItem_GetSubList_wp },
  { id := "bytecode-wp-w19o-Lib-idlelib-editor-py-EditorWindow--extra-help-callback"
    pyFile := "Lib/idlelib/editor.py"
    pyFns := ["EditorWindow._extra_help_callback"]
    statement := "Certified bytecode WP with E37 blind external spec (4/8 non-trivial mutants killed, 1 paths, sha256=b3fb345758521423)."
    source := "Lib/idlelib/editor.py:EditorWindow._extra_help_callback"
    status := .proven
    prop := ``w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_spec
    thm := some ``w19o_Lib_idlelib_editor_py_EditorWindow__extra_help_callback_wp }
]

end PyLean.Bytecode.Wave19o
