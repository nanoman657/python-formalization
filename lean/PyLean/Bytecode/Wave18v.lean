import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 18 (Wave18v): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave18v

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w18v_Lib_unittest_mock_py__patch_dict___enter___code : Code :=
{
  name := "__enter__"
  qualname := "_patch_dict.__enter__"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Patch the dict."]
  names := #["_patch_dict", "in_dict"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_mock_py__patch_dict___enter___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_dict___enter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_patch_dict" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 : Rt) (arg0 m2 self3 call4 a7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_dict___enter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_patch_dict" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "in_dict" (rt5) = .ok a7 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (a7) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_mock_py__patch_dict___enter___wp : w18v_Lib_unittest_mock_py__patch_dict___enter___spec := by
  unfold w18v_Lib_unittest_mock_py__patch_dict___enter___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_mock_py__patch_dict_start_code : Code :=
{
  name := "start"
  qualname := "_patch_dict.start"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Activate a patch, returning any created mock."]
  names := #["__enter__", "_patch", "_active_patches", "append"]
  localsplusnames := #["self", "result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_mock_py__patch_dict_start_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_dict_start_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "__enter__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt10 rt14 : Rt) (arg0 m2 self3 call4 g6 a9 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_dict_start_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "__enter__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "_patch" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getAttr ctx (g6) "_active_patches" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "append" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg0]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (call4) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_mock_py__patch_dict_start_wp : w18v_Lib_unittest_mock_py__patch_dict_start_spec := by
  unfold w18v_Lib_unittest_mock_py__patch_dict_start_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_mock_py__patch_dict_stop_code : Code :=
{
  name := "stop"
  qualname := "_patch_dict.stop"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Stop an active patch."]
  names := #["_patch", "_active_patches", "remove", "ValueError", "__exit__"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 31, 53, 0, 181, 11, 65, 4, 3, 193, 3, 1, 65, 4, 3]
}

def w18v_Lib_unittest_mock_py__patch_dict_stop_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt9 rt10 rt14 : Rt) (g1 a4 m6 self7 arg0 call8 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_dict_stop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_patch" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "_active_patches" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "remove" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "__exit__" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [.none, .none, .none]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_dict_stop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_patch" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_dict_stop_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_patch" r = .error (.exc ev1) { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)) → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 3 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_mock_py__patch_dict_stop_wp : w18v_Lib_unittest_mock_py__patch_dict_stop_spec := by
  unfold w18v_Lib_unittest_mock_py__patch_dict_stop_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_mock_py__patch_stopall_code : Code :=
{
  name := "_patch_stopall"
  qualname := "_patch_stopall"
  flags := 67108867
  argcount := 0
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Stop all active patches. LIFO to unroll nested patches."]
  names := #["reversed", "_patch", "_active_patches", "stop"]
  localsplusnames := #["patch"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_mock_py__patch_stopall_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_stopall_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "reversed" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt11 rt12 : Rt) (g1 g3 a6 call7 it9 idx10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_stopall_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "reversed" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_patch" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "_active_patches" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt11 rt14 rt15 rt19 rt20 : Rt) (g1 g3 a6 call7 it9 idx10 item12 idx13 m16 self17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py__patch_stopall_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "reversed" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_patch" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "_active_patches" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call7) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (0 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item12) "stop" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) []) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ((rt19).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt19) = .ok none rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_mock_py__patch_stopall_wp : w18v_Lib_unittest_mock_py__patch_stopall_spec := by
  unfold w18v_Lib_unittest_mock_py__patch_stopall_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_mock_py_MagicProxy___init___code : Code :=
{
  name := "__init__"
  qualname := "MagicProxy.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["name", "parent"]
  localsplusnames := #["self", "name", "parent"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_mock_py_MagicProxy___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py_MagicProxy___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 : Rt) (arg1 arg0 arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_mock_py_MagicProxy___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "name" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "parent" (arg2) (rt1) = .ok () rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_mock_py_MagicProxy___init___wp : w18v_Lib_unittest_mock_py_MagicProxy___init___spec := by
  unfold w18v_Lib_unittest_mock_py_MagicProxy___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_result_py_TestResult_addSkip_code : Code :=
{
  name := "addSkip"
  qualname := "TestResult.addSkip"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Called when a test is skipped."]
  names := #["skipped", "append"]
  localsplusnames := #["self", "test", "reason"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_result_py_TestResult_addSkip_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_result_py_TestResult_addSkip_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "skipped" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg1 arg2 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_result_py_TestResult_addSkip_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "skipped" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "append" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok none ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) })) →
    (isFunction (m4) ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok false ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.ref (rt3).heap.size]) [] ({ rt3 with heap := (rt3).heap.push (.tuple ([arg1, arg2] : List Val).toArray) }) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_result_py_TestResult_addSkip_wp : w18v_Lib_unittest_result_py_TestResult_addSkip_spec := by
  unfold w18v_Lib_unittest_result_py_TestResult_addSkip_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_code : Code :=
{
  name := "addExpectedFailure"
  qualname := "TestResult.addExpectedFailure"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Called when an expected failure/error occurred."]
  names := #["expectedFailures", "append", "_exc_info_to_string"]
  localsplusnames := #["self", "test", "err"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "expectedFailures" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt10 rt12 : Rt) (arg0 a2 m4 self5 arg1 m7 self8 arg2 call9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "expectedFailures" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "append" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "_exc_info_to_string" (rt3) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg2, arg1]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (methodParts (m4) ({ rt10 with heap := (rt10).heap.push (.tuple ([arg1, call9] : List Val).toArray) }) = .ok none ({ rt10 with heap := (rt10).heap.push (.tuple ([arg1, call9] : List Val).toArray) })) →
    (isFunction (m4) ({ rt10 with heap := (rt10).heap.push (.tuple ([arg1, call9] : List Val).toArray) }) = .ok false ({ rt10 with heap := (rt10).heap.push (.tuple ([arg1, call9] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [.ref (rt10).heap.size]) [] ({ rt10 with heap := (rt10).heap.push (.tuple ([arg1, call9] : List Val).toArray) }) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_wp : w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_spec := by
  unfold w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_runner_py__WritelnDecorator___init___code : Code :=
{
  name := "__init__"
  qualname := "_WritelnDecorator.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["stream"]
  localsplusnames := #["self", "stream"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_runner_py__WritelnDecorator___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_runner_py__WritelnDecorator___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_runner_py__WritelnDecorator___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "stream" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_runner_py__WritelnDecorator___init___wp : w18v_Lib_unittest_runner_py__WritelnDecorator___init___spec := by
  unfold w18v_Lib_unittest_runner_py__WritelnDecorator___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_code (k_0 : Val) : Code :=
{
  name := "_makeResult"
  qualname := "TextTestRunner._makeResult"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[k_0]
  names := #["resultclass", "stream", "descriptions", "verbosity", "durations", "TypeError"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 60, 65, 0, 0, 193, 0, 60, 65, 63, 3, 193, 62, 1, 65, 63, 3]
}

def w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 rt14 : Rt) (k_0 arg0 m2 self3 a5 a7 a9 a11 callkw13 : Val) (kw12 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "resultclass" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt1) = .ok a5 rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "descriptions" (rt4) = .ok a7 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt6) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt8) = .ok a11 rt10) →
    (kwNames (k_0) (rt10) = .ok kw12 (rt10)) →
    (methodParts (m2) (rt10) = .ok none (rt10)) →
    (isFunction (m2) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [a5, a7, a9, a11]) kw12 (rt10) = .ok callkw13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (callkw13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt8 rt11 rt13 rt15 rt18 : Rt) (k_0 arg0 ev1 g3 m9 self10 a12 a14 a16 call17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "resultclass" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TypeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "resultclass" (rt7) = .ok (m9, self10) rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "stream" (rt8) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "descriptions" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt13) = .ok a16 rt15) →
    (methodParts (m9) (rt15) = .ok none (rt15)) →
    (isFunction (m9) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [a12, a14, a16]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call17) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt18) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt18)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (k_0 arg0 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_code k_0) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "resultclass" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "TypeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_wp : w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_spec := by
  unfold w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_signals_py_removeResult_code : Code :=
{
  name := "removeResult"
  qualname := "removeResult"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none]
  names := #["bool", "_results", "pop"]
  localsplusnames := #["result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_signals_py_removeResult_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_signals_py_removeResult_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "bool" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt11 : Rt) (g1 g3 m6 self7 arg0 call8 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_signals_py_removeResult_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "bool" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_results" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getMethod ctx (g3) "pop" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg0, .none]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (methodParts (g1) (rt9) = .ok none (rt9)) →
    (isFunction (g1) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call8]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (call10) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_signals_py_removeResult_wp : w18v_Lib_unittest_signals_py_removeResult_spec := by
  unfold w18v_Lib_unittest_signals_py_removeResult_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_suite_py_BaseTestSuite___iter___code : Code :=
{
  name := "__iter__"
  qualname := "BaseTestSuite.__iter__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["iter", "_tests"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_suite_py_BaseTestSuite___iter___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_suite_py_BaseTestSuite___iter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "iter" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_suite_py_BaseTestSuite___iter___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "iter" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_tests" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_suite_py_BaseTestSuite___iter___wp : w18v_Lib_unittest_suite_py_BaseTestSuite___iter___spec := by
  unfold w18v_Lib_unittest_suite_py_BaseTestSuite___iter___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_suite_py_BaseTestSuite_debug_code : Code :=
{
  name := "debug"
  qualname := "BaseTestSuite.debug"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Run the tests without collecting errors in a TestResult"]
  names := #["debug"]
  localsplusnames := #["self", "test"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_unittest_suite_py_BaseTestSuite_debug_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_suite_py_BaseTestSuite_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (arg0 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_suite_py_BaseTestSuite_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt7 rt11 rt12 : Rt) (arg0 it1 idx2 item4 idx5 m8 self9 call10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_suite_py_BaseTestSuite_debug_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item4) "debug" (rt6) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    ((rt11).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_suite_py_BaseTestSuite_debug_wp : w18v_Lib_unittest_suite_py_BaseTestSuite_debug_spec := by
  unfold w18v_Lib_unittest_suite_py_BaseTestSuite_debug_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_unittest_util_py_unorderable_list_difference_code : Code :=
{
  name := "unorderable_list_difference"
  qualname := "unorderable_list_difference"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Same behavior as sorted_list_difference but\nfor lists of unorderable items (like dicts).\n\nAs it does a linear search per item (remove) it\nhas O(n*n) performance."]
  names := #["pop", "remove", "ValueError", "append"]
  localsplusnames := #["expected", "actual", "missing", "item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 78 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[157, 17, 51, 0, 179, 28, 65, 19, 3, 193, 18, 1, 65, 19, 3]
}

def w18v_Lib_unittest_util_py_unorderable_list_difference_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_util_py_unorderable_list_difference_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg0) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 arg1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_util_py_unorderable_list_difference_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg0) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok false rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.ref (rt2).heap.size) { { rt2 with heap := (rt2).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg1] : List Val).toArray) } with pyRecursionRemaining := ({ rt2 with heap := (rt2).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg1] : List Val).toArray) }).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt12 rt14 : Rt) (arg0 m4 self5 call6 arg1 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_unittest_util_py_unorderable_list_difference_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (arg0) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg0) "pop" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg1) "remove" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [call6]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ((rt12).pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (arg0) (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.ref (rt14).heap.size) { { rt14 with heap := (rt14).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg1] : List Val).toArray) } with pyRecursionRemaining := ({ rt14 with heap := (rt14).heap.push (.tuple ([.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg1] : List Val).toArray) }).pyRecursionRemaining + 1 })

theorem w18v_Lib_unittest_util_py_unorderable_list_difference_wp : w18v_Lib_unittest_util_py_unorderable_list_difference_spec := by
  unfold w18v_Lib_unittest_util_py_unorderable_list_difference_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_Request_add_header_code : Code :=
{
  name := "add_header"
  qualname := "Request.add_header"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["headers", "capitalize"]
  localsplusnames := #["self", "key", "val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_Request_add_header_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_add_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "headers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 : Rt) (arg2 arg0 a2 arg1 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_add_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "headers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (arg1) "capitalize" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setItem ctx (a2) (call6) (arg2) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_Request_add_header_wp : w18v_Lib_urllib_request_py_Request_add_header_spec := by
  unfold w18v_Lib_urllib_request_py_Request_add_header_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_Request_add_unredirected_header_code : Code :=
{
  name := "add_unredirected_header"
  qualname := "Request.add_unredirected_header"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["unredirected_hdrs", "capitalize"]
  localsplusnames := #["self", "key", "val"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_Request_add_unredirected_header_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_add_unredirected_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "unredirected_hdrs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 : Rt) (arg2 arg0 a2 arg1 m4 self5 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_add_unredirected_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "unredirected_hdrs" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (arg1) "capitalize" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setItem ctx (a2) (call6) (arg2) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_Request_add_unredirected_header_wp : w18v_Lib_urllib_request_py_Request_add_unredirected_header_spec := by
  unfold w18v_Lib_urllib_request_py_Request_add_unredirected_header_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_Request_get_header_code : Code :=
{
  name := "get_header"
  qualname := "Request.get_header"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none]
  names := #["headers", "get", "unredirected_hdrs"]
  localsplusnames := #["self", "header_name", "default"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_Request_get_header_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_get_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "headers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt12 rt14 : Rt) (arg0 a2 m4 self5 arg1 a7 m9 self10 arg2 call11 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_get_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "headers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "get" (rt1) = .ok (m4, self5) rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "unredirected_hdrs" (rt3) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "get" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg1, arg2]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (m4) (rt12) = .ok none (rt12)) →
    (isFunction (m4) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (call13) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_Request_get_header_wp : w18v_Lib_urllib_request_py_Request_get_header_spec := by
  unfold w18v_Lib_urllib_request_py_Request_get_header_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_Request_remove_header_code : Code :=
{
  name := "remove_header"
  qualname := "Request.remove_header"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["headers", "pop", "unredirected_hdrs"]
  localsplusnames := #["self", "header_name"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_Request_remove_header_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_remove_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "headers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt14 : Rt) (arg0 a2 m4 self5 arg1 call6 a9 m11 self12 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_Request_remove_header_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "headers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "pop" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, .none]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "unredirected_hdrs" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "pop" (rt8) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg1, .none]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_Request_remove_header_wp : w18v_Lib_urllib_request_py_Request_remove_header_spec := by
  unfold w18v_Lib_urllib_request_py_Request_remove_header_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_BaseHandler_add_parent_code : Code :=
{
  name := "add_parent"
  qualname := "BaseHandler.add_parent"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["parent"]
  localsplusnames := #["self", "parent"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_BaseHandler_add_parent_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_BaseHandler_add_parent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "parent" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_BaseHandler_add_parent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "parent" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_BaseHandler_add_parent_wp : w18v_Lib_urllib_request_py_BaseHandler_add_parent_spec := by
  unfold w18v_Lib_urllib_request_py_BaseHandler_add_parent_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___code : Code :=
{
  name := "__init__"
  qualname := "HTTPPasswordMgr.__init__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["passwd"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 : Rt) (mp1 arg0 ev4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "passwd" (mp1) (rt3) = .error (.exc ev4) rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev4)) (excFinalRt P { f with instrPtr := 4 } (ev4) (rt5))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt4 : Rt) (mp1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp1 rt2) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp1) : RM Unit) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "passwd" (mp1) (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___wp : w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___spec := by
  unfold w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___code : Code :=
{
  name := "__init__"
  qualname := "HTTPPasswordMgrWithPriorAuth.__init__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.none]
  names := #["authenticated", "super", "__init__"]
  localsplusnames := #["self", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_DEREF, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt5 rt7 : Rt) (cf2 mp3 arg0 ev6 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "authenticated" (mp3) (rt5) = .error (.exc ev6) rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev6)) (excFinalRt P { f with instrPtr := 5 } (ev6) (rt7))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt5 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (cf2 mp3 arg0 g7 dv9 sup11 sa13 call15 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (1 < f.fast.size) →
    (mkDict ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mp3 rt4) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp3) : RM Unit) (rt4) = .ok () rt5) →
    (∀ ctx, om.setAttr ctx (arg0) "authenticated" (mp3) (rt5) = .ok () rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "super" r = .ok g7 { r with rt := rt8 }) →
    (cellGet (cf2) (rt8) = .ok dv9 rt10) →
    (dv9 ≠ .null) →
    (∀ ctx, om.call ctx (g7) (if (9 &&& 2 != 0) || (g7 == .cls "super") then [dv9, arg0] else []) [] (rt10) = .ok sup11 rt12) →
    (∀ ctx, om.getAttr ctx (sup11) "__init__" (rt12) = .ok sa13 rt14) →
    (methodParts (sa13) (rt14) = .ok none (rt14)) →
    (isFunction (sa13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (sa13) (withSelf (.null) []) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___wp : w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___spec := by
  unfold w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_code : Code :=
{
  name := "set_http_debuglevel"
  qualname := "AbstractHTTPHandler.set_http_debuglevel"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_debuglevel"]
  localsplusnames := #["self", "level"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_debuglevel" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg1 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_debuglevel" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.none) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_wp : w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_spec := by
  unfold w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_code : Code :=
{
  name := "http_request"
  qualname := "HTTPCookieProcessor.http_request"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["cookiejar", "add_cookie_header"]
  localsplusnames := #["self", "request"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cookiejar" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "cookiejar" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "add_cookie_header" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (arg1) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_wp : w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_spec := by
  unfold w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_code : Code :=
{
  name := "http_response"
  qualname := "HTTPCookieProcessor.http_response"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["cookiejar", "extract_cookies"]
  localsplusnames := #["self", "request", "response"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "cookiejar" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg2 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "cookiejar" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "extract_cookies" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg2, arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (arg2) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_wp : w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_spec := by
  unfold w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_response_py_addbase___exit___code : Code :=
{
  name := "__exit__"
  qualname := "addbase.__exit__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["close"]
  localsplusnames := #["self", "type", "value", "traceback"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_response_py_addbase___exit___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addbase___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "close" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addbase___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "close" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_response_py_addbase___exit___wp : w18v_Lib_urllib_response_py_addbase___exit___spec := by
  unfold w18v_Lib_urllib_response_py_addbase___exit___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_response_py_addclosehook___init___code : Code :=
{
  name := "__init__"
  qualname := "addclosehook.__init__"
  flags := 134217735
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.none]
  names := #["super", "addclosehook", "__init__", "closehook", "hookargs"]
  localsplusnames := #["self", "fp", "closehook", "hookargs", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_response_py_addclosehook___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addclosehook___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt14 : Rt) (cf2 g3 g5 arg0 sup7 sa9 arg1 call11 arg2 arg3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addclosehook___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "addclosehook" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.call ctx (g3) [g5, arg0] [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "closehook" (arg2) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "hookargs" (arg3) (rt13) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_response_py_addclosehook___init___wp : w18v_Lib_urllib_response_py_addclosehook___init___spec := by
  unfold w18v_Lib_urllib_response_py_addclosehook___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_response_py_addinfo___init___code : Code :=
{
  name := "__init__"
  qualname := "addinfo.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 1
  stacksize := 3
  consts := #[.none]
  names := #["super", "addinfo", "__init__", "headers"]
  localsplusnames := #["self", "fp", "headers", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_response_py_addinfo___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addinfo___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 : Rt) (cf2 g3 g5 arg0 sup7 sa9 arg1 call11 arg2 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addinfo___init___code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "addinfo" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.call ctx (g3) [g5, arg0] [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "headers" (arg2) (rt12) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_response_py_addinfo___init___wp : w18v_Lib_urllib_response_py_addinfo___init___spec := by
  unfold w18v_Lib_urllib_response_py_addinfo___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_response_py_addinfourl___init___code : Code :=
{
  name := "__init__"
  qualname := "addinfourl.__init__"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 1
  stacksize := 4
  consts := #[.none]
  names := #["super", "addinfourl", "__init__", "url", "code"]
  localsplusnames := #["self", "fp", "headers", "url", "code", "__class__"]
  instrs := #[{ op := .COPY_FREE_VARS, arg := 1 }, { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SUPER_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_response_py_addinfourl___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addinfourl___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .error (.exc ev3) { r with rt := rt4 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 3 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 rt6 rt8 rt10 rt12 rt13 rt14 : Rt) (cf2 g3 g5 arg0 sup7 sa9 arg1 arg2 call11 arg3 arg4 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_response_py_addinfourl___init___code) →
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
    (getFunc f.funcobj ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok fnobj1 ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    ((tupleItems fnobj1.closure : RM (Array Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok #[cf2] ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })) →
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "super" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "addinfourl" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.call ctx (g3) [g5, arg0] [] (rt6) = .ok sup7 rt8) →
    (∀ ctx, om.getAttr ctx (sup7) "__init__" (rt8) = .ok sa9 rt10) →
    (methodParts (sa9) (rt10) = .ok none (rt10)) →
    (isFunction (sa9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (sa9) (withSelf (.null) [arg1, arg2]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "url" (arg3) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "code" (arg4) (rt13) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_response_py_addinfourl___init___wp : w18v_Lib_urllib_response_py_addinfourl___init___spec := by
  unfold w18v_Lib_urllib_response_py_addinfourl___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_code : Code :=
{
  name := "modified"
  qualname := "RobotFileParser.modified"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Sets the time the robots.txt file was last fetched to the\ncurrent time.\n\n"]
  names := #["time", "last_checked"]
  localsplusnames := #["self", "time"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IMPORT_NAME, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (mod1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx (fr : Frame), om.importName ctx fr "time" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "time" (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 : Rt) (mod1 m4 self5 call6 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx (fr : Frame), om.importName ctx fr "time" (.none) (Val.int 0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok mod1 rt2) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (mod1) "time" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) []) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "last_checked" (call6) (rt7) = .ok () rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_wp : w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_spec := by
  unfold w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_urllib_robotparser_py_Entry___init___code : Code :=
{
  name := "__init__"
  qualname := "Entry.__init__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["useragents", "rulelines", "delay", "req_rate"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_urllib_robotparser_py_Entry___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_robotparser_py_Entry___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "useragents" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_urllib_robotparser_py_Entry___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "useragents" (.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size) ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list ([] : List Val).toArray) }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "rulelines" (.ref (rt1).heap.size) ({ rt1 with heap := (rt1).heap.push (.list ([] : List Val).toArray) }) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "delay" (.none) (rt2) = .ok () rt3) →
    (∀ ctx, om.setAttr ctx (arg0) "req_rate" (.none) (rt3) = .ok () rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w18v_Lib_urllib_robotparser_py_Entry___init___wp : w18v_Lib_urllib_robotparser_py_Entry___init___spec := by
  unfold w18v_Lib_urllib_robotparser_py_Entry___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w18v_Lib_wave_py_Wave_read___del___code : Code :=
{
  name := "__del__"
  qualname := "Wave_read.__del__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["close"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w18v_Lib_wave_py_Wave_read___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_wave_py_Wave_read___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "close" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 : Rt) (arg0 m2 self3 call4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w18v_Lib_wave_py_Wave_read___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "close" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 })

theorem w18v_Lib_wave_py_Wave_read___del___wp : w18v_Lib_wave_py_Wave_read___del___spec := by
  unfold w18v_Lib_wave_py_Wave_read___del___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w18v-Lib-unittest-mock-py--patch-dict---enter--"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch_dict.__enter__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5b55bd92dca6c3e9)."
    source := "Lib/unittest/mock.py:_patch_dict.__enter__"
    status := .proven
    prop := ``w18v_Lib_unittest_mock_py__patch_dict___enter___spec
    thm := some ``w18v_Lib_unittest_mock_py__patch_dict___enter___wp },
  { id := "bytecode-wp-w18v-Lib-unittest-mock-py--patch-dict-start"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch_dict.start"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8cb2f9bf2d61df82)."
    source := "Lib/unittest/mock.py:_patch_dict.start"
    status := .proven
    prop := ``w18v_Lib_unittest_mock_py__patch_dict_start_spec
    thm := some ``w18v_Lib_unittest_mock_py__patch_dict_start_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-mock-py--patch-dict-stop"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch_dict.stop"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=23092d2472552bc6)."
    source := "Lib/unittest/mock.py:_patch_dict.stop"
    status := .proven
    prop := ``w18v_Lib_unittest_mock_py__patch_dict_stop_spec
    thm := some ``w18v_Lib_unittest_mock_py__patch_dict_stop_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-mock-py--patch-stopall"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch_stopall"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=8bd60756bde92839)."
    source := "Lib/unittest/mock.py:_patch_stopall"
    status := .proven
    prop := ``w18v_Lib_unittest_mock_py__patch_stopall_spec
    thm := some ``w18v_Lib_unittest_mock_py__patch_stopall_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-mock-py-MagicProxy---init--"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["MagicProxy.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7f893144c6de6ce7)."
    source := "Lib/unittest/mock.py:MagicProxy.__init__"
    status := .proven
    prop := ``w18v_Lib_unittest_mock_py_MagicProxy___init___spec
    thm := some ``w18v_Lib_unittest_mock_py_MagicProxy___init___wp },
  { id := "bytecode-wp-w18v-Lib-unittest-result-py-TestResult-addSkip"
    pyFile := "Lib/unittest/result.py"
    pyFns := ["TestResult.addSkip"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=16761e2abede1d91)."
    source := "Lib/unittest/result.py:TestResult.addSkip"
    status := .proven
    prop := ``w18v_Lib_unittest_result_py_TestResult_addSkip_spec
    thm := some ``w18v_Lib_unittest_result_py_TestResult_addSkip_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-result-py-TestResult-addExpectedFailure"
    pyFile := "Lib/unittest/result.py"
    pyFns := ["TestResult.addExpectedFailure"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=3579c018db47776c)."
    source := "Lib/unittest/result.py:TestResult.addExpectedFailure"
    status := .proven
    prop := ``w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_spec
    thm := some ``w18v_Lib_unittest_result_py_TestResult_addExpectedFailure_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-runner-py--WritelnDecorator---init--"
    pyFile := "Lib/unittest/runner.py"
    pyFns := ["_WritelnDecorator.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/unittest/runner.py:_WritelnDecorator.__init__"
    status := .proven
    prop := ``w18v_Lib_unittest_runner_py__WritelnDecorator___init___spec
    thm := some ``w18v_Lib_unittest_runner_py__WritelnDecorator___init___wp },
  { id := "bytecode-wp-w18v-Lib-unittest-runner-py-TextTestRunner--makeResult"
    pyFile := "Lib/unittest/runner.py"
    pyFns := ["TextTestRunner._makeResult"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=599267db356ec2cf)."
    source := "Lib/unittest/runner.py:TextTestRunner._makeResult"
    status := .proven
    prop := ``w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_spec
    thm := some ``w18v_Lib_unittest_runner_py_TextTestRunner__makeResult_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-signals-py-removeResult"
    pyFile := "Lib/unittest/signals.py"
    pyFns := ["removeResult"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=619e28d0f2a38eb6)."
    source := "Lib/unittest/signals.py:removeResult"
    status := .proven
    prop := ``w18v_Lib_unittest_signals_py_removeResult_spec
    thm := some ``w18v_Lib_unittest_signals_py_removeResult_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-suite-py-BaseTestSuite---iter--"
    pyFile := "Lib/unittest/suite.py"
    pyFns := ["BaseTestSuite.__iter__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=4ca5879c53f20df5)."
    source := "Lib/unittest/suite.py:BaseTestSuite.__iter__"
    status := .proven
    prop := ``w18v_Lib_unittest_suite_py_BaseTestSuite___iter___spec
    thm := some ``w18v_Lib_unittest_suite_py_BaseTestSuite___iter___wp },
  { id := "bytecode-wp-w18v-Lib-unittest-suite-py-BaseTestSuite-debug"
    pyFile := "Lib/unittest/suite.py"
    pyFns := ["BaseTestSuite.debug"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 3 paths, sha256=fb73a1bc61c46019)."
    source := "Lib/unittest/suite.py:BaseTestSuite.debug"
    status := .proven
    prop := ``w18v_Lib_unittest_suite_py_BaseTestSuite_debug_spec
    thm := some ``w18v_Lib_unittest_suite_py_BaseTestSuite_debug_wp },
  { id := "bytecode-wp-w18v-Lib-unittest-util-py-unorderable-list-difference"
    pyFile := "Lib/unittest/util.py"
    pyFns := ["unorderable_list_difference"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=e0e57c5c08464ebb)."
    source := "Lib/unittest/util.py:unorderable_list_difference"
    status := .proven
    prop := ``w18v_Lib_unittest_util_py_unorderable_list_difference_spec
    thm := some ``w18v_Lib_unittest_util_py_unorderable_list_difference_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-Request-add-header"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["Request.add_header"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=21f1129b30d967a5)."
    source := "Lib/urllib/request.py:Request.add_header"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_Request_add_header_spec
    thm := some ``w18v_Lib_urllib_request_py_Request_add_header_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-Request-add-unredirected-header"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["Request.add_unredirected_header"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=21f1129b30d967a5)."
    source := "Lib/urllib/request.py:Request.add_unredirected_header"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_Request_add_unredirected_header_spec
    thm := some ``w18v_Lib_urllib_request_py_Request_add_unredirected_header_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-Request-get-header"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["Request.get_header"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5cf14cdab7148ca4)."
    source := "Lib/urllib/request.py:Request.get_header"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_Request_get_header_spec
    thm := some ``w18v_Lib_urllib_request_py_Request_get_header_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-Request-remove-header"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["Request.remove_header"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=f0978b118acd9083)."
    source := "Lib/urllib/request.py:Request.remove_header"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_Request_remove_header_spec
    thm := some ``w18v_Lib_urllib_request_py_Request_remove_header_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-BaseHandler-add-parent"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["BaseHandler.add_parent"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/urllib/request.py:BaseHandler.add_parent"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_BaseHandler_add_parent_spec
    thm := some ``w18v_Lib_urllib_request_py_BaseHandler_add_parent_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-HTTPPasswordMgr---init--"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["HTTPPasswordMgr.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=c3c80770ca21ff9b)."
    source := "Lib/urllib/request.py:HTTPPasswordMgr.__init__"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___spec
    thm := some ``w18v_Lib_urllib_request_py_HTTPPasswordMgr___init___wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-HTTPPasswordMgrWithPriorAuth---init--"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["HTTPPasswordMgrWithPriorAuth.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=3a5a0e35d9704eff)."
    source := "Lib/urllib/request.py:HTTPPasswordMgrWithPriorAuth.__init__"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___spec
    thm := some ``w18v_Lib_urllib_request_py_HTTPPasswordMgrWithPriorAuth___init___wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-AbstractHTTPHandler-set-http-debuglevel"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["AbstractHTTPHandler.set_http_debuglevel"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ad3d34631ae0f37)."
    source := "Lib/urllib/request.py:AbstractHTTPHandler.set_http_debuglevel"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_spec
    thm := some ``w18v_Lib_urllib_request_py_AbstractHTTPHandler_set_http_debuglevel_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-HTTPCookieProcessor-http-request"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["HTTPCookieProcessor.http_request"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8ada7fe775ae23ab)."
    source := "Lib/urllib/request.py:HTTPCookieProcessor.http_request"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_spec
    thm := some ``w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_request_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-request-py-HTTPCookieProcessor-http-response"
    pyFile := "Lib/urllib/request.py"
    pyFns := ["HTTPCookieProcessor.http_response"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=143d50cb43e5c799)."
    source := "Lib/urllib/request.py:HTTPCookieProcessor.http_response"
    status := .proven
    prop := ``w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_spec
    thm := some ``w18v_Lib_urllib_request_py_HTTPCookieProcessor_http_response_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-response-py-addbase---exit--"
    pyFile := "Lib/urllib/response.py"
    pyFns := ["addbase.__exit__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=ce5e343891df462a)."
    source := "Lib/urllib/response.py:addbase.__exit__"
    status := .proven
    prop := ``w18v_Lib_urllib_response_py_addbase___exit___spec
    thm := some ``w18v_Lib_urllib_response_py_addbase___exit___wp },
  { id := "bytecode-wp-w18v-Lib-urllib-response-py-addclosehook---init--"
    pyFile := "Lib/urllib/response.py"
    pyFns := ["addclosehook.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=db821cbab2906f20)."
    source := "Lib/urllib/response.py:addclosehook.__init__"
    status := .proven
    prop := ``w18v_Lib_urllib_response_py_addclosehook___init___spec
    thm := some ``w18v_Lib_urllib_response_py_addclosehook___init___wp },
  { id := "bytecode-wp-w18v-Lib-urllib-response-py-addinfo---init--"
    pyFile := "Lib/urllib/response.py"
    pyFns := ["addinfo.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=1c0a684c5fb7fd6c)."
    source := "Lib/urllib/response.py:addinfo.__init__"
    status := .proven
    prop := ``w18v_Lib_urllib_response_py_addinfo___init___spec
    thm := some ``w18v_Lib_urllib_response_py_addinfo___init___wp },
  { id := "bytecode-wp-w18v-Lib-urllib-response-py-addinfourl---init--"
    pyFile := "Lib/urllib/response.py"
    pyFns := ["addinfourl.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=130f6ba873105d0c)."
    source := "Lib/urllib/response.py:addinfourl.__init__"
    status := .proven
    prop := ``w18v_Lib_urllib_response_py_addinfourl___init___spec
    thm := some ``w18v_Lib_urllib_response_py_addinfourl___init___wp },
  { id := "bytecode-wp-w18v-Lib-urllib-robotparser-py-RobotFileParser-modified"
    pyFile := "Lib/urllib/robotparser.py"
    pyFns := ["RobotFileParser.modified"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=96a36140024b71fb)."
    source := "Lib/urllib/robotparser.py:RobotFileParser.modified"
    status := .proven
    prop := ``w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_spec
    thm := some ``w18v_Lib_urllib_robotparser_py_RobotFileParser_modified_wp },
  { id := "bytecode-wp-w18v-Lib-urllib-robotparser-py-Entry---init--"
    pyFile := "Lib/urllib/robotparser.py"
    pyFns := ["Entry.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/4 non-trivial mutants killed, 2 paths, sha256=ab0417d16a4edfdb)."
    source := "Lib/urllib/robotparser.py:Entry.__init__"
    status := .proven
    prop := ``w18v_Lib_urllib_robotparser_py_Entry___init___spec
    thm := some ``w18v_Lib_urllib_robotparser_py_Entry___init___wp },
  { id := "bytecode-wp-w18v-Lib-wave-py-Wave-read---del--"
    pyFile := "Lib/wave.py"
    pyFns := ["Wave_read.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=ce5e343891df462a)."
    source := "Lib/wave.py:Wave_read.__del__"
    status := .proven
    prop := ``w18v_Lib_wave_py_Wave_read___del___spec
    thm := some ``w18v_Lib_wave_py_Wave_read___del___wp }
]

end PyLean.Bytecode.Wave18v
