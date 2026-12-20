import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 17 (Wave17at): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave17at

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w17at_Lib_unittest_case_py__enter_context_code : Code :=
{
  name := "_enter_context"
  qualname := "_enter_context"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "'", .str ".", .str "' object does not support the context manager protocol", .str " but it supports the asynchronous context manager protocol. Did you mean to use enterAsyncContext()?"]
  names := #["type", "__enter__", "__exit__", "AttributeError", "__module__", "__qualname__", "__aenter__", "__aexit__", "TypeError"]
  localsplusnames := #["cm", "addcleanup", "cls", "enter", "exit", "msg", "result"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 95 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 5 }, { op := .STORE_FAST, arg := 5 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 5 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .JUMP_FORWARD, arg := 17 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_FORWARD, arg := 4 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RAISE_VARARGS, arg := 2 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[142, 24, 59, 0, 187, 40, 66, 36, 3, 193, 36, 24, 66, 6, 2, 193, 60, 10, 66, 36, 3, 194, 6, 11, 66, 20, 5, 194, 17, 2, 66, 36, 3, 194, 19, 1, 66, 20, 5, 194, 20, 16, 66, 36, 3]
}

def w17at_Lib_unittest_case_py__enter_context_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__enter_context_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt10 rt12 : Rt) (g1 arg0 call3 a6 a8 call9 arg1 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__enter_context_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "__enter__" (rt4) = .ok a6 rt5) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call3) "__exit__" (rt5) = .ok a8 rt7) →
    (4 < f.fast.size) →
    (methodParts (a6) (rt7) = .ok none (rt7)) →
    (isFunction (a6) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) [arg0]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (6 < f.fast.size) →
    (methodParts (arg1) (rt10) = .ok none (rt10)) →
    (isFunction (arg1) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (arg1) (withSelf (.null) [a8, arg0, .none, .none, .none]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (call9) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py__enter_context_wp : w17at_Lib_unittest_case_py__enter_context_spec := by
  unfold w17at_Lib_unittest_case_py__enter_context_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_expectedFailure_code : Code :=
{
  name := "expectedFailure"
  qualname := "expectedFailure"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.bool true]
  names := #["__unittest_expecting_failure__"]
  localsplusnames := #["test_item"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py_expectedFailure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_expectedFailure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "__unittest_expecting_failure__" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 : Rt) (arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_expectedFailure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "__unittest_expecting_failure__" (.bool true) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (arg0) { rt1 with pyRecursionRemaining := (rt1).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_expectedFailure_wp : w17at_Lib_unittest_case_py_expectedFailure_spec := by
  unfold w17at_Lib_unittest_case_py_expectedFailure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py__AssertWarnsContext___enter___code (k_1 : Val) : Code :=
{
  name := "__enter__"
  qualname := "_AssertWarnsContext.__enter__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "__warningregistry__", k_1, .str "always"]
  names := #["list", "sys", "modules", "values", "getattr", "__warningregistry__", "warnings", "catch_warnings", "warnings_manager", "__enter__", "simplefilter"]
  localsplusnames := #["self", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py__AssertWarnsContext___enter___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertWarnsContext___enter___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt16 rt17 rt19 rt20 rt24 rt25 rt26 rt28 rt32 rt33 rt35 rt36 rt39 : Rt) (k_1 g1 g3 a6 m8 self9 call10 call12 it14 idx15 g18 a21 callkw23 arg0 a27 m29 self30 call31 g34 a37 call38 : Val) (kw22 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertWarnsContext___enter___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "values" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (g1) (rt11) = .ok none (rt11)) →
    (isFunction (g1) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call12) : RM (List Val)) (rt13) = .ok [it14, idx15] rt16) →
    (∀ e, (virtualNext e (it14) (idx15) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "warnings" r = .ok g18 { r with rt := rt19 }) →
    (∀ ctx, om.getAttr ctx (g18) "catch_warnings" (rt19) = .ok a21 rt20) →
    (kwNames (k_1) (rt20) = .ok kw22 (rt20)) →
    (methodParts (a21) (rt20) = .ok none (rt20)) →
    (isFunction (a21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (a21) (withSelf (.null) [.bool true]) kw22 (rt20) = .ok callkw23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "warnings_manager" (callkw23) (rt24) = .ok () rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.getMethod ctx (a27) "__enter__" (rt26) = .ok (m29, self30) rt28) →
    (methodParts (m29) (rt28) = .ok none (rt28)) →
    (isFunction (m29) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) []) [] (rt28) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "warnings" (call31) (rt32) = .ok () rt33) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "warnings" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getAttr ctx (g34) "simplefilter" (rt35) = .ok a37 rt36) →
    (methodParts (a37) (rt36) = .ok none (rt36)) →
    (isFunction (a37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (a37) (withSelf (.null) [.str "always"]) [] (rt36) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (arg0) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt16 rt19 rt21 rt23 rt25 rt27 rt28 rt29 rt30 rt32 rt33 rt37 rt38 rt39 rt41 rt45 rt46 rt48 rt49 rt52 : Rt) (k_1 g1 g3 a6 m8 self9 call10 call12 it14 idx15 item17 idx18 g20 call22 mp26 g31 a34 callkw36 arg0 a40 m42 self43 call44 g47 a50 call51 : Val) (kw35 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertWarnsContext___enter___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "values" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (g1) (rt11) = .ok none (rt11)) →
    (isFunction (g1) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call12) : RM (List Val)) (rt13) = .ok [it14, idx15] rt16) →
    (∀ e, (virtualNext e (it14) (idx15) : RM (Option (Val × Val))) (rt16) = .ok (some (item17, idx18)) rt19) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "getattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [item17, .str "__warningregistry__", .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok true rt25) →
    (mkDict (rt25) = .ok mp26 rt27) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp26) : RM Unit) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (item17) "__warningregistry__" (mp26) (rt28) = .ok () rt29) →
    ((rt29).pendingExc = .null) →
    (∀ e, (virtualNext e (it14) (idx18) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "warnings" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (g31) "catch_warnings" (rt32) = .ok a34 rt33) →
    (kwNames (k_1) (rt33) = .ok kw35 (rt33)) →
    (methodParts (a34) (rt33) = .ok none (rt33)) →
    (isFunction (a34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (a34) (withSelf (.null) [.bool true]) kw35 (rt33) = .ok callkw36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "warnings_manager" (callkw36) (rt37) = .ok () rt38) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.getMethod ctx (a40) "__enter__" (rt39) = .ok (m42, self43) rt41) →
    (methodParts (m42) (rt41) = .ok none (rt41)) →
    (isFunction (m42) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (m42) (withSelf (self43) []) [] (rt41) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "warnings" (call44) (rt45) = .ok () rt46) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "warnings" r = .ok g47 { r with rt := rt48 }) →
    (∀ ctx, om.getAttr ctx (g47) "simplefilter" (rt48) = .ok a50 rt49) →
    (methodParts (a50) (rt49) = .ok none (rt49)) →
    (isFunction (a50) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (a50) (withSelf (.null) [.str "always"]) [] (rt49) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (arg0) { rt52 with pyRecursionRemaining := (rt52).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt16 rt19 rt21 rt23 rt25 rt26 rt28 rt29 rt33 rt34 rt35 rt37 rt41 rt42 rt44 rt45 rt48 : Rt) (k_1 g1 g3 a6 m8 self9 call10 call12 it14 idx15 item17 idx18 g20 call22 g27 a30 callkw32 arg0 a36 m38 self39 call40 g43 a46 call47 : Val) (kw31 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertWarnsContext___enter___code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "list" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "sys" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "modules" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "values" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (g1) (rt11) = .ok none (rt11)) →
    (isFunction (g1) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call12) : RM (List Val)) (rt13) = .ok [it14, idx15] rt16) →
    (∀ e, (virtualNext e (it14) (idx15) : RM (Option (Val × Val))) (rt16) = .ok (some (item17, idx18)) rt19) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "getattr" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [item17, .str "__warningregistry__", .none]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok false rt25) →
    ((rt25).pendingExc = .null) →
    (∀ e, (virtualNext e (it14) (idx18) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "warnings" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "catch_warnings" (rt28) = .ok a30 rt29) →
    (kwNames (k_1) (rt29) = .ok kw31 (rt29)) →
    (methodParts (a30) (rt29) = .ok none (rt29)) →
    (isFunction (a30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (a30) (withSelf (.null) [.bool true]) kw31 (rt29) = .ok callkw32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "warnings_manager" (callkw32) (rt33) = .ok () rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.getMethod ctx (a36) "__enter__" (rt35) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) []) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "warnings" (call40) (rt41) = .ok () rt42) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt42 → loadGlobal e "warnings" r = .ok g43 { r with rt := rt44 }) →
    (∀ ctx, om.getAttr ctx (g43) "simplefilter" (rt44) = .ok a46 rt45) →
    (methodParts (a46) (rt45) = .ok none (rt45)) →
    (isFunction (a46) (rt45) = .ok false (rt45)) →
    (∀ ctx, om.call ctx (a46) (withSelf (.null) [.str "always"]) [] (rt45) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (arg0) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py__AssertWarnsContext___enter___wp : w17at_Lib_unittest_case_py__AssertWarnsContext___enter___spec := by
  unfold w17at_Lib_unittest_case_py__AssertWarnsContext___enter___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___code : Code :=
{
  name := "__exit__"
  qualname := "_AssertNotWarnsContext.__exit__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .str " triggered"]
  names := #["warnings_manager", "__exit__", "expected", "__name__", "AttributeError", "str", "warnings", "message", "isinstance", "_raiseFailure"]
  localsplusnames := #["self", "exc_type", "exc_value", "tb", "exc_name", "m", "w"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 96 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 117 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[165, 22, 66, 14, 0, 194, 14, 32, 66, 49, 3, 194, 48, 1, 66, 49, 3]
}

def w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt12 rt16 rt17 : Rt) (arg0 a2 m4 self5 arg1 arg2 arg3 call6 a9 a11 a13 it14 idx15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "__exit__" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg2, arg3]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "expected" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "__name__" (rt8) = .ok a11 rt10) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt10) = .ok a13 rt12) →
    (∀ e c, (getIterStack e c (a13) : RM (List Val)) (rt12) = .ok [it14, idx15] rt16) →
    (∀ e, (virtualNext e (it14) (idx15) : RM (Option (Val × Val))) (rt16) = .ok none rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 : Rt) (arg0 a2 m4 self5 arg1 arg2 arg3 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "__exit__" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg2, arg3]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (arg1 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt12 rt16 rt19 rt20 rt23 rt24 rt27 rt29 rt30 rt34 rt36 rt37 : Rt) (arg0 a2 m4 self5 arg1 arg2 arg3 call6 a9 a11 a13 it14 idx15 item17 idx18 a21 g22 a25 call26 m31 self32 fmt33 call35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "__exit__" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg2, arg3]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "expected" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "__name__" (rt8) = .ok a11 rt10) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt10) = .ok a13 rt12) →
    (∀ e c, (getIterStack e c (a13) : RM (List Val)) (rt12) = .ok [it14, idx15] rt16) →
    (∀ e, (virtualNext e (it14) (idx15) : RM (Option (Val × Val))) (rt16) = .ok (some (item17, idx18)) rt19) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item17) "message" (rt19) = .ok a21 rt20) →
    (6 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "isinstance" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (arg0) "expected" (rt23) = .ok a25 rt24) →
    (methodParts (g22) (rt24) = .ok none (rt24)) →
    (isFunction (g22) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [a21, a25]) [] (rt24) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok true rt29) →
    (∀ ctx, om.getMethod ctx (arg0) "_raiseFailure" (rt29) = .ok (m31, self32) rt30) →
    (∀ sv, (a11) ≠ .str sv) →
    (∀ ctx, om.format ctx (a11) .null (rt30) = .ok fmt33 rt34) →
    (methodParts (m31) (rt34) = .ok none (rt34)) →
    (isFunction (m31) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [.str (String.join (([fmt33, Val.str " triggered"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ((rt36).pendingExc = .null) →
    (∀ e, (virtualNext e (it14) (idx18) : RM (Option (Val × Val))) (rt36) = .ok none rt37) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt12 rt16 rt19 rt20 rt23 rt24 rt27 rt29 rt30 : Rt) (arg0 a2 m4 self5 arg1 arg2 arg3 call6 a9 a11 a13 it14 idx15 item17 idx18 a21 g22 a25 call26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getAttr ctx (arg0) "warnings_manager" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "__exit__" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg2, arg3]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (arg1 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "expected" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "__name__" (rt8) = .ok a11 rt10) →
    (4 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt10) = .ok a13 rt12) →
    (∀ e c, (getIterStack e c (a13) : RM (List Val)) (rt12) = .ok [it14, idx15] rt16) →
    (∀ e, (virtualNext e (it14) (idx15) : RM (Option (Val × Val))) (rt16) = .ok (some (item17, idx18)) rt19) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item17) "message" (rt19) = .ok a21 rt20) →
    (6 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "isinstance" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (arg0) "expected" (rt23) = .ok a25 rt24) →
    (methodParts (g22) (rt24) = .ok none (rt24)) →
    (isFunction (g22) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [a21, a25]) [] (rt24) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call26) (rt27) = .ok false rt29) →
    ((rt29).pendingExc = .null) →
    (∀ e, (virtualNext e (it14) (idx18) : RM (Option (Val × Val))) (rt29) = .ok none rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___wp : w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___spec := by
  unfold w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase___init___code : Code :=
{
  name := "__init__"
  qualname := "TestCase.__init__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Create an instance of the class that will use the named test\nmethod when executed. Raises a ValueError if the instance does\nnot have a method with the specified name.\n", .str "No test", .str "runTest", .str "no such test method in ", .str ": ", .str "assertDictEqual", .str "assertListEqual", .str "assertTupleEqual", .str "assertSetEqual", .str "assertMultiLineEqual"]
  names := #["_testMethodName", "_outcome", "_testMethodDoc", "getattr", "__doc__", "AttributeError", "ValueError", "__class__", "_cleanups", "_subtest", "_type_equality_funcs", "addTypeEqualityFunc", "dict", "list", "tuple", "set", "frozenset", "str"]
  localsplusnames := #["self", "methodName", "testMethod"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 9 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST, arg := 1 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 204 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[151, 11, 67, 14, 0, 195, 14, 47, 68, 0, 3, 195, 63, 1, 68, 0, 3]
}

def w17at_Lib_unittest_case_py_TestCase___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_testMethodName" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt5 rt7 rt8 rt10 rt11 rt12 rt14 rt15 rt16 rt17 rt21 rt23 rt24 rt28 rt30 rt31 rt35 rt37 rt38 rt42 rt44 rt45 rt49 rt51 rt52 rt56 rt58 : Rt) (arg1 arg0 g4 call6 a9 mp13 m18 self19 g20 call22 m25 self26 g27 call29 m32 self33 g34 call36 m39 self40 g41 call43 m46 self47 g48 call50 m53 self54 g55 call57 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.setAttr ctx (arg0) "_testMethodName" (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "_outcome" (.none) (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "_testMethodDoc" (.str "No test") (rt2) = .ok () rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "getattr" r = .ok g4 { r with rt := rt5 }) →
    (methodParts (g4) (rt5) = .ok none (rt5)) →
    (isFunction (g4) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g4) (withSelf (.null) [arg0, arg1]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call6) "__doc__" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.setAttr ctx (arg0) "_testMethodDoc" (a9) (rt8) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "_cleanups" (.ref (rt10).heap.size) ({ rt10 with heap := (rt10).heap.push (.list ([] : List Val).toArray) }) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "_subtest" (.none) (rt11) = .ok () rt12) →
    (mkDict (rt12) = .ok mp13 rt14) →
    (∀ e, (dictFromItems e (([] : List Val)) (mp13) : RM Unit) (rt14) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_type_equality_funcs" (mp13) (rt15) = .ok () rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "addTypeEqualityFunc" (rt16) = .ok (m18, self19) rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "dict" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (m18) (rt21) = .ok none (rt21)) →
    (isFunction (m18) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [g20, .str "assertDictEqual"]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "addTypeEqualityFunc" (rt23) = .ok (m25, self26) rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "list" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (m25) (rt28) = .ok none (rt28)) →
    (isFunction (m25) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [g27, .str "assertListEqual"]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "addTypeEqualityFunc" (rt30) = .ok (m32, self33) rt31) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt31 → loadGlobal e "tuple" r = .ok g34 { r with rt := rt35 }) →
    (methodParts (m32) (rt35) = .ok none (rt35)) →
    (isFunction (m32) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [g34, .str "assertTupleEqual"]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "addTypeEqualityFunc" (rt37) = .ok (m39, self40) rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "set" r = .ok g41 { r with rt := rt42 }) →
    (methodParts (m39) (rt42) = .ok none (rt42)) →
    (isFunction (m39) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [g41, .str "assertSetEqual"]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "addTypeEqualityFunc" (rt44) = .ok (m46, self47) rt45) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt45 → loadGlobal e "frozenset" r = .ok g48 { r with rt := rt49 }) →
    (methodParts (m46) (rt49) = .ok none (rt49)) →
    (isFunction (m46) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m46) (withSelf (self47) [g48, .str "assertSetEqual"]) [] (rt49) = .ok call50 rt51) →
    (rt51.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "addTypeEqualityFunc" (rt51) = .ok (m53, self54) rt52) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt52 → loadGlobal e "str" r = .ok g55 { r with rt := rt56 }) →
    (methodParts (m53) (rt56) = .ok none (rt56)) →
    (isFunction (m53) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m53) (withSelf (self54) [g55, .str "assertMultiLineEqual"]) [] (rt56) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 66) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase___init___wp : w17at_Lib_unittest_case_py_TestCase___init___spec := by
  unfold w17at_Lib_unittest_case_py_TestCase___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_code : Code :=
{
  name := "_addExpectedFailure"
  qualname := "TestCase._addExpectedFailure"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "TestResult has no addExpectedFailure method, reporting as passes"]
  names := #["addExpectedFailure", "AttributeError", "warnings", "warn", "RuntimeWarning", "addSuccess"]
  localsplusnames := #["self", "result", "exc_info", "addExpectedFailure"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 12, 25, 0, 153, 56, 65, 21, 3, 193, 20, 1, 65, 21, 3]
}

def w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg1 a2 arg0 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg1) "addExpectedFailure" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (3 < f.fast.size) →
    (methodParts (a2) (rt1) = .ok none (rt1)) →
    (isFunction (a2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [arg0, arg2]) [] (rt1) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt13 rt15 rt16 rt19 : Rt) (arg1 ev1 g3 g8 a11 g12 call14 a17 arg0 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addExpectedFailure" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "warnings" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "warn" (rt9) = .ok a11 rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "RuntimeWarning" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (a11) (rt13) = .ok none (rt13)) →
    (isFunction (a11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [.str "TestResult has no addExpectedFailure method, reporting as passes", g12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg1) "addSuccess" (rt15) = .ok a17 rt16) →
    (methodParts (a17) (rt16) = .ok none (rt16)) →
    (isFunction (a17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (a17) (withSelf (.null) [arg0]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt19) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt19)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg1 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addExpectedFailure" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_wp : w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase__addDuration_code : Code :=
{
  name := "_addDuration"
  qualname := "TestCase._addDuration"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "TestResult has no addDuration method"]
  names := #["addDuration", "AttributeError", "warnings", "warn", "RuntimeWarning"]
  localsplusnames := #["self", "result", "elapsed", "addDuration"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[131, 12, 25, 0, 153, 38, 65, 3, 3, 193, 2, 1, 65, 3, 3]
}

def w17at_Lib_unittest_case_py_TestCase__addDuration_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg1 a2 arg0 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__addDuration_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg1) "addDuration" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (3 < f.fast.size) →
    (methodParts (a2) (rt1) = .ok none (rt1)) →
    (isFunction (a2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (a2) (withSelf (.null) [arg0, arg2]) [] (rt1) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt9 rt10 rt13 rt15 : Rt) (arg1 ev1 g3 g8 a11 g12 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__addDuration_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addDuration" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok true rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "warnings" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "warn" (rt9) = .ok a11 rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "RuntimeWarning" r = .ok g12 { r with rt := rt13 }) →
    (methodParts (a11) (rt13) = .ok none (rt13)) →
    (isFunction (a11) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a11) (withSelf (.null) [.str "TestResult has no addDuration method", g12]) [] (rt13) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt15) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt15)).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 : Rt) (arg1 ev1 g3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__addDuration_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg1) "addDuration" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = setExcInfoVal (ev1) (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)) → loadGlobal e "AttributeError" r = .ok g3 { r with rt := rt4 }) →
    (checkExceptTypeValid (g3) (rt4) = .ok () rt5) →
    (givenMatches (ev1) 8 (g3) (rt5) = .ok false rt7) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .error (.exc (ev1)) { setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7) with pyRecursionRemaining := (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P { f with instrPtr := 4 } (ev1) (rt2)))) (rt7)).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase__addDuration_wp : w17at_Lib_unittest_case_py_TestCase__addDuration_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase__addDuration_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_code : Code :=
{
  name := "_getAssertEqualityFunc"
  qualname := "TestCase._getAssertEqualityFunc"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Get a detailed comparison function for the types of the two args.\n\nReturns: A callable accepting (first, second, msg=None) that will\nraise a failure exception if first != second with a useful human\nreadable error message for those types.\n"]
  names := #["type", "_type_equality_funcs", "get", "isinstance", "str", "getattr", "_baseAssertEqual"]
  localsplusnames := #["self", "first", "second", "asserter"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 76 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 : Rt) (g1 arg1 call3 g5 arg2 call7 arg0 a10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_code) →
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
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (((((if pyIs (rt8) (call3) (call7) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ ctx, om.getAttr ctx (arg0) "_baseAssertEqual" (rt8) = .ok a10 rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (a10) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt20 : Rt) (g1 arg1 call3 g5 arg2 call7 arg0 a10 m12 self13 g14 call16 call18 a21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_code) →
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
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (((((if pyIs (rt8) (call3) (call7) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_type_equality_funcs" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "type" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (m12) (rt17) = .ok none (rt17)) →
    (isFunction (m12) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (call18 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_baseAssertEqual" (rt19) = .ok a21 rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (a21) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt21 rt23 rt25 rt27 rt29 rt31 : Rt) (g1 arg1 call3 g5 arg2 call7 arg0 a10 m12 self13 g14 call16 call18 g20 g22 call24 g28 call30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_code) →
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
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (((((if pyIs (rt8) (call3) (call7) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_type_equality_funcs" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "type" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (m12) (rt17) = .ok none (rt17)) →
    (isFunction (m12) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (call18 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "isinstance" r = .ok g20 { r with rt := rt21 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "str" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g20) (rt23) = .ok none (rt23)) →
    (isFunction (g20) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call18, g22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok true rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "getattr" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg0, call18]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .ok (call30) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt11 rt15 rt17 rt19 rt21 rt23 rt25 rt27 : Rt) (g1 arg1 call3 g5 arg2 call7 arg0 a10 m12 self13 g14 call16 call18 g20 g22 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_code) →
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
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg2]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (((((if pyIs (rt8) (call3) (call7) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_type_equality_funcs" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "get" (rt9) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "type" r = .ok g14 { r with rt := rt15 }) →
    (methodParts (g14) (rt15) = .ok none (rt15)) →
    (isFunction (g14) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [arg1]) [] (rt15) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (methodParts (m12) (rt17) = .ok none (rt17)) →
    (isFunction (m12) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [call16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (call18 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "isinstance" r = .ok g20 { r with rt := rt21 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "str" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g20) (rt23) = .ok none (rt23)) →
    (isFunction (g20) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [call18, g22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call24) (rt25) = .ok false rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (call18) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_wp : w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_code : Code :=
{
  name := "assertNotIsInstance"
  qualname := "TestCase.assertNotIsInstance"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Included for symmetry with assertIsInstance.", .str " is an instance of "]
  names := #["isinstance", "tuple", "safe_repr", "fail", "_formatMessage"]
  localsplusnames := #["self", "obj", "cls", "msg", "x", "standardMsg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 106 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 4 }, { op := .STORE_FAST, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 53 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg1 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt17 rt18 rt20 rt22 rt24 rt26 rt27 rt30 rt34 rt36 : Rt) (g1 arg1 arg2 call3 g7 g9 call11 it15 idx16 g19 call21 fmt23 arg0 m28 self29 m31 self32 arg3 call33 call35 : Val) (cv25 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_code) →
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
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "tuple" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok none rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "safe_repr" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [arg1]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ sv, (call21) ≠ .str sv) →
    (∀ ctx, om.format ctx (call21) .null (rt22) = .ok fmt23 rt24) →
    (∀ ctx, om.repr ctx (arg2) (rt24) = .ok (.str cv25) rt26) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt26) = .ok (m28, self29) rt27) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt27) = .ok (m31, self32) rt30) →
    (methodParts (m31) (rt30) = .ok none (rt30)) →
    (isFunction (m31) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m31) (withSelf (self32) [arg3, .str (String.join (([fmt23, Val.str " is an instance of ", Val.str cv25] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt30) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (methodParts (m28) (rt34) = .ok none (rt34)) →
    (isFunction (m28) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [call33]) [] (rt34) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (.none) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt23 rt26 rt30 rt32 : Rt) (g1 arg1 arg2 call3 g7 g9 call11 g15 call17 fmt19 arg0 m24 self25 m27 self28 arg3 call29 call31 : Val) (cv21 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_code) →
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
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "tuple" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "safe_repr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg1]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ sv, (call17) ≠ .str sv) →
    (∀ ctx, om.format ctx (call17) .null (rt18) = .ok fmt19 rt20) →
    (∀ ctx, om.repr ctx (arg2) (rt20) = .ok (.str cv21) rt22) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [arg3, .str (String.join (([fmt19, Val.str " is an instance of ", Val.str cv21] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt17 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt35 rt38 rt42 rt44 : Rt) (g1 arg1 arg2 call3 g7 g9 call11 it15 idx16 item18 idx19 g21 call23 g27 call29 fmt31 arg0 m36 self37 m39 self40 arg3 call41 call43 : Val) (cv33 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_code) →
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
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "tuple" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok (some (item18, idx19)) rt20) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "isinstance" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg1, item18]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "safe_repr" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g27) (rt28) = .ok none (rt28)) →
    (isFunction (g27) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g27) (withSelf (.null) [arg1]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ sv, (call29) ≠ .str sv) →
    (∀ ctx, om.format ctx (call29) .null (rt30) = .ok fmt31 rt32) →
    (∀ ctx, om.repr ctx (item18) (rt32) = .ok (.str cv33) rt34) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt34) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt35) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg3, .str (String.join (([fmt31, Val.str " is an instance of ", Val.str cv33] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (methodParts (m36) (rt42) = .ok none (rt42)) →
    (isFunction (m36) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [call41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt17 rt20 rt22 rt24 rt26 rt27 rt29 rt31 rt33 rt35 rt36 rt39 rt43 rt45 : Rt) (g1 arg1 arg2 call3 g7 g9 call11 it15 idx16 item18 idx19 g21 call23 g28 call30 fmt32 arg0 m37 self38 m40 self41 arg3 call42 call44 : Val) (cv34 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_code) →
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
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "tuple" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg2, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt14) = .ok [it15, idx16] rt17) →
    (∀ e, (virtualNext e (it15) (idx16) : RM (Option (Val × Val))) (rt17) = .ok (some (item18, idx19)) rt20) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "isinstance" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg1, item18]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok false rt26) →
    ((rt26).pendingExc = .null) →
    (∀ e, (virtualNext e (it15) (idx19) : RM (Option (Val × Val))) (rt26) = .ok none rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "safe_repr" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg1]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ sv, (call30) ≠ .str sv) →
    (∀ ctx, om.format ctx (call30) .null (rt31) = .ok fmt32 rt33) →
    (∀ ctx, om.repr ctx (arg2) (rt33) = .ok (.str cv34) rt35) →
    (5 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt35) = .ok (m37, self38) rt36) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt36) = .ok (m40, self41) rt39) →
    (methodParts (m40) (rt39) = .ok none (rt39)) →
    (isFunction (m40) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [arg3, .str (String.join (([fmt32, Val.str " is an instance of ", Val.str cv34] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt39) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (methodParts (m37) (rt43) = .ok none (rt43)) →
    (isFunction (m37) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [call42]) [] (rt43) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt45 with pyRecursionRemaining := (rt45).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_wp : w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase_assertHasAttr_code : Code :=
{
  name := "assertHasAttr"
  qualname := "TestCase.assertHasAttr"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "module ", .str " has no attribute ", .str "type object ", .str " object has no attribute "]
  names := #["hasattr", "isinstance", "types", "ModuleType", "__name__", "type", "fail", "_formatMessage"]
  localsplusnames := #["self", "obj", "name", "msg", "standardMsg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 159 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 71 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 28 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py_TestCase_assertHasAttr_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg1 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt17 rt20 rt22 rt23 rt26 rt30 rt32 : Rt) (g1 arg1 arg2 call3 g7 g9 a12 call13 a18 arg0 m24 self25 m27 self28 arg3 call29 call31 : Val) (cv19 cv21 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "types" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ModuleType" (rt10) = .ok a12 rt11) →
    (methodParts (g7) (rt11) = .ok none (rt11)) →
    (isFunction (g7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.repr ctx (a18) (rt17) = .ok (.str cv19) rt20) →
    (∀ ctx, om.repr ctx (arg2) (rt20) = .ok (.str cv21) rt22) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [arg3, .str (String.join (([Val.str "module ", Val.str cv19, Val.str " has no attribute ", Val.str cv21] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt25 rt28 rt30 rt31 rt34 rt38 rt40 : Rt) (g1 arg1 arg2 call3 g7 g9 a12 call13 g17 g19 call21 a26 arg0 m32 self33 m35 self36 arg3 call37 call39 : Val) (cv27 cv29 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "types" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ModuleType" (rt10) = .ok a12 rt11) →
    (methodParts (g7) (rt11) = .ok none (rt11)) →
    (isFunction (g7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "isinstance" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, g19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.repr ctx (a26) (rt25) = .ok (.str cv27) rt28) →
    (∀ ctx, om.repr ctx (arg2) (rt28) = .ok (.str cv29) rt30) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt31) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [arg3, .str (String.join (([Val.str "type object ", Val.str cv27, Val.str " has no attribute ", Val.str cv29] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (methodParts (m32) (rt38) = .ok none (rt38)) →
    (isFunction (m32) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call37]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt34 rt35 rt38 rt42 rt44 : Rt) (g1 arg1 arg2 call3 g7 g9 a12 call13 g17 g19 call21 g25 call27 a30 arg0 m36 self37 m39 self40 arg3 call41 call43 : Val) (cv31 cv33 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "types" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ModuleType" (rt10) = .ok a12 rt11) →
    (methodParts (g7) (rt11) = .ok none (rt11)) →
    (isFunction (g7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "isinstance" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, g19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "type" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [arg1]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call27) "__name__" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.repr ctx (a30) (rt29) = .ok (.str cv31) rt32) →
    (∀ ctx, om.repr ctx (arg2) (rt32) = .ok (.str cv33) rt34) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt34) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt35) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg3, .str (String.join (([Val.str cv31, Val.str " object has no attribute ", Val.str cv33] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (methodParts (m36) (rt42) = .ok none (rt42)) →
    (isFunction (m36) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [call41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase_assertHasAttr_wp : w17at_Lib_unittest_case_py_TestCase_assertHasAttr_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase_assertHasAttr_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_code : Code :=
{
  name := "assertNotHasAttr"
  qualname := "TestCase.assertNotHasAttr"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "module ", .str " has unexpected attribute ", .str "type object ", .str " object has unexpected attribute "]
  names := #["hasattr", "isinstance", "types", "ModuleType", "__name__", "type", "fail", "_formatMessage"]
  localsplusnames := #["self", "obj", "name", "msg", "standardMsg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 159 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 71 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .STORE_FAST, arg := 4 }, { op := .JUMP_FORWARD, arg := 28 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 3 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 arg1 arg2 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt17 rt20 rt22 rt23 rt26 rt30 rt32 : Rt) (g1 arg1 arg2 call3 g7 g9 a12 call13 a18 arg0 m24 self25 m27 self28 arg3 call29 call31 : Val) (cv19 cv21 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "types" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ModuleType" (rt10) = .ok a12 rt11) →
    (methodParts (g7) (rt11) = .ok none (rt11)) →
    (isFunction (g7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.repr ctx (a18) (rt17) = .ok (.str cv19) rt20) →
    (∀ ctx, om.repr ctx (arg2) (rt20) = .ok (.str cv21) rt22) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt22) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt23) = .ok (m27, self28) rt26) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [arg3, .str (String.join (([Val.str "module ", Val.str cv19, Val.str " has unexpected attribute ", Val.str cv21] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt26) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (methodParts (m24) (rt30) = .ok none (rt30)) →
    (isFunction (m24) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [call29]) [] (rt30) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt25 rt28 rt30 rt31 rt34 rt38 rt40 : Rt) (g1 arg1 arg2 call3 g7 g9 a12 call13 g17 g19 call21 a26 arg0 m32 self33 m35 self36 arg3 call37 call39 : Val) (cv27 cv29 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "types" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ModuleType" (rt10) = .ok a12 rt11) →
    (methodParts (g7) (rt11) = .ok none (rt11)) →
    (isFunction (g7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "isinstance" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, g19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg1) "__name__" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.repr ctx (a26) (rt25) = .ok (.str cv27) rt28) →
    (∀ ctx, om.repr ctx (arg2) (rt28) = .ok (.str cv29) rt30) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt31) = .ok (m35, self36) rt34) →
    (methodParts (m35) (rt34) = .ok none (rt34)) →
    (isFunction (m35) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [arg3, .str (String.join (([Val.str "type object ", Val.str cv27, Val.str " has unexpected attribute ", Val.str cv29] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt34) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (methodParts (m32) (rt38) = .ok none (rt38)) →
    (isFunction (m32) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call37]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 rt34 rt35 rt38 rt42 rt44 : Rt) (g1 arg1 arg2 call3 g7 g9 a12 call13 g17 g19 call21 g25 call27 a30 arg0 m36 self37 m39 self40 arg3 call41 call43 : Val) (cv31 cv33 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "hasattr" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, arg2]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "types" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "ModuleType" (rt10) = .ok a12 rt11) →
    (methodParts (g7) (rt11) = .ok none (rt11)) →
    (isFunction (g7) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, a12]) [] (rt11) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "isinstance" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g17) (rt20) = .ok none (rt20)) →
    (isFunction (g17) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [arg1, g19]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call21) (rt22) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "type" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [arg1]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call27) "__name__" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.repr ctx (a30) (rt29) = .ok (.str cv31) rt32) →
    (∀ ctx, om.repr ctx (arg2) (rt32) = .ok (.str cv33) rt34) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt34) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt35) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [arg3, .str (String.join (([Val.str cv31, Val.str " object has unexpected attribute ", Val.str cv33] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (methodParts (m36) (rt42) = .ok none (rt42)) →
    (isFunction (m36) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [call41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_wp : w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase_assertRegex_code : Code :=
{
  name := "assertRegex"
  qualname := "TestCase.assertRegex"
  flags := 201326595
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Fail the test unless the text matches the regular expression.", .str "expected_regex must not be empty.", .str "Regex didn't match: ", .str " not found in "]
  names := #["isinstance", "str", "bytes", "re", "compile", "search", "pattern", "_formatMessage", "failureException"]
  localsplusnames := #["self", "text", "expected_regex", "msg", "standardMsg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py_TestCase_assertRegex_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertRegex_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 arg2 g3 g5 call7 call13 ev15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertRegex_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok false rt12) →
    (methodParts (.cls "AssertionError") (rt12) = .ok none (rt12)) →
    (isFunction (.cls "AssertionError") (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (.cls "AssertionError") (withSelf (.str "expected_regex must not be empty.") []) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call13) (Val.null) (rt14) = .error (.exc ev15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev15)) (excFinalRt P { f with instrPtr := 44 } (ev15) (rt16))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 : Rt) (g1 arg2 g3 g5 call7 m12 self13 arg1 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertRegex_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ ctx, om.getMethod ctx (arg2) "search" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok true rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 rt17 rt18 rt21 rt23 rt24 rt28 rt29 rt33 rt35 : Rt) (g1 arg2 g3 g5 call7 m12 self13 arg1 call14 a19 arg0 m25 self26 arg3 call27 m30 self31 call32 ev34 : Val) (cv20 cv22 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertRegex_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ ctx, om.getMethod ctx (arg2) "search" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call14) (rt15) = .ok false rt17) →
    (∀ ctx, om.getAttr ctx (arg2) "pattern" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.repr ctx (a19) (rt18) = .ok (.str cv20) rt21) →
    (∀ ctx, om.repr ctx (arg1) (rt21) = .ok (.str cv22) rt23) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg3, .str (String.join (([Val.str "Regex didn't match: ", Val.str cv20, Val.str " not found in ", Val.str cv22] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "failureException" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [call27]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call32) (Val.null) (rt33) = .error (.exc ev34) rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .error (.exc (ev34)) (excFinalRt P { f with instrPtr := 143 } (ev34) (rt35))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt23 rt25 : Rt) (g1 arg2 g3 g5 call7 g13 a16 call17 m20 self21 arg1 call22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertRegex_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "re" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "compile" (rt14) = .ok a16 rt15) →
    (methodParts (a16) (rt15) = .ok none (rt15)) →
    (isFunction (a16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [arg2]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call17) "search" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg1]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok true rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt18 rt19 rt23 rt25 rt26 rt29 rt31 rt32 rt36 rt37 rt41 rt43 : Rt) (g1 arg2 g3 g5 call7 g13 a16 call17 m20 self21 arg1 call22 a27 arg0 m33 self34 arg3 call35 m38 self39 call40 ev42 : Val) (cv28 cv30 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase_assertRegex_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "str" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "bytes" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok none ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (isFunction (g1) ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok false ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, .ref (rt6).heap.size]) [] ({ rt6 with heap := (rt6).heap.push (.tuple ([g3, g5] : List Val).toArray) }) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ ctx, om.isTrue ctx (arg2) (rt10) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "re" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (g13) "compile" (rt14) = .ok a16 rt15) →
    (methodParts (a16) (rt15) = .ok none (rt15)) →
    (isFunction (a16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (a16) (withSelf (.null) [arg2]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call17) "search" (rt18) = .ok (m20, self21) rt19) →
    (methodParts (m20) (rt19) = .ok none (rt19)) →
    (isFunction (m20) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m20) (withSelf (self21) [arg1]) [] (rt19) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok false rt25) →
    (∀ ctx, om.getAttr ctx (call17) "pattern" (rt25) = .ok a27 rt26) →
    (∀ ctx, om.repr ctx (a27) (rt26) = .ok (.str cv28) rt29) →
    (∀ ctx, om.repr ctx (arg1) (rt29) = .ok (.str cv30) rt31) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [arg3, .str (String.join (([Val.str "Regex didn't match: ", Val.str cv28, Val.str " not found in ", Val.str cv30] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "failureException" (rt36) = .ok (m38, self39) rt37) →
    (methodParts (m38) (rt37) = .ok none (rt37)) →
    (isFunction (m38) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (m38) (withSelf (self39) [call35]) [] (rt37) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call40) (Val.null) (rt41) = .error (.exc ev42) rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .error (.exc (ev42)) (excFinalRt P { f with instrPtr := 143 } (ev42) (rt43)))

theorem w17at_Lib_unittest_case_py_TestCase_assertRegex_wp : w17at_Lib_unittest_case_py_TestCase_assertRegex_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase_assertRegex_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_case_py_TestCase__tail_type_check_code : Code :=
{
  name := "_tail_type_check"
  qualname := "TestCase._tail_type_check"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.str "Expected str, not ", .str "Expected bytes, not "]
  names := #["isinstance", "tuple", "str", "fail", "_formatMessage", "type", "__name__", "bytes", "bytearray"]
  localsplusnames := #["self", "s", "tails", "msg", "tail"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 221 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 82 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 104 }, { op := .CACHE, arg := 0 }, { op := .JUMP_BACKWARD, arg := 106 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 136 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 166 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 223 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_case_py_TestCase__tail_type_check_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt12 : Rt) (g1 arg2 g3 call5 it9 idx10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt12 : Rt) (g1 arg2 g3 call5 it9 idx10 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (.ref (rt8).heap.size) : RM (List Val)) ({ rt8 with heap := (rt8).heap.push (.tuple ([arg2] : List Val).toArray) }) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok none rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 arg1 g25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "str" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g23) (rt26) = .ok none (rt26)) →
    (isFunction (g23) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg1, g25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok true rt30) →
    ((rt30).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt30) = .ok none rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt34 rt38 rt40 rt41 rt44 rt46 rt48 rt49 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 arg1 g25 call27 arg0 m32 self33 m35 self36 arg3 g37 call39 a42 fmt43 call45 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "str" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g23) (rt26) = .ok none (rt26)) →
    (isFunction (g23) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg1, g25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok false rt30) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt31) = .ok (m35, self36) rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "type" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g37) (rt38) = .ok none (rt38)) →
    (isFunction (g37) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g37) (withSelf (.null) [arg1]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call39) "__name__" (rt40) = .ok a42 rt41) →
    (∀ sv, (a42) ≠ .str sv) →
    (∀ ctx, om.format ctx (a42) .null (rt41) = .ok fmt43 rt44) →
    (methodParts (m35) (rt44) = .ok none (rt44)) →
    (isFunction (m35) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [arg3, .str (String.join (([Val.str "Expected str, not ", fmt43] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (methodParts (m32) (rt46) = .ok none (rt46)) →
    (isFunction (m32) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call45]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ((rt48).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt48) = .ok none rt49) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt33 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 g25 g27 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "bytes" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "bytearray" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (isFunction (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [item12, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok false rt32) →
    ((rt32).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 arg1 g25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (.ref (rt8).heap.size) : RM (List Val)) ({ rt8 with heap := (rt8).heap.push (.tuple ([arg2] : List Val).toArray) }) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "str" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g23) (rt26) = .ok none (rt26)) →
    (isFunction (g23) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg1, g25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok true rt30) →
    ((rt30).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt30) = .ok none rt31) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt31 with pyRecursionRemaining := (rt31).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt31 rt34 rt38 rt40 rt41 rt44 rt46 rt48 rt49 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 arg1 g25 call27 arg0 m32 self33 m35 self36 arg3 g37 call39 a42 fmt43 call45 call47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (.ref (rt8).heap.size) : RM (List Val)) ({ rt8 with heap := (rt8).heap.push (.tuple ([arg2] : List Val).toArray) }) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "str" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g23) (rt26) = .ok none (rt26)) →
    (isFunction (g23) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [arg1, g25]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok false rt30) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt30) = .ok (m32, self33) rt31) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt31) = .ok (m35, self36) rt34) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "type" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g37) (rt38) = .ok none (rt38)) →
    (isFunction (g37) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (g37) (withSelf (.null) [arg1]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call39) "__name__" (rt40) = .ok a42 rt41) →
    (∀ sv, (a42) ≠ .str sv) →
    (∀ ctx, om.format ctx (a42) .null (rt41) = .ok fmt43 rt44) →
    (methodParts (m35) (rt44) = .ok none (rt44)) →
    (isFunction (m35) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m35) (withSelf (self36) [arg3, .str (String.join (([Val.str "Expected str, not ", fmt43] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt44) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (methodParts (m32) (rt46) = .ok none (rt46)) →
    (isFunction (m32) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (m32) (withSelf (self33) [call45]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    ((rt48).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt48) = .ok none rt49) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (.none) { rt49 with pyRecursionRemaining := (rt49).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt33 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 g25 g27 call29 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (.ref (rt8).heap.size) : RM (List Val)) ({ rt8 with heap := (rt8).heap.push (.tuple ([arg2] : List Val).toArray) }) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "bytes" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "bytearray" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (isFunction (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [item12, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok false rt32) →
    ((rt32).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt32) = .ok none rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt43 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 g25 g27 call29 g33 arg1 g35 g37 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "bytes" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "bytearray" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (isFunction (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [item12, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok true rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "isinstance" r = .ok g33 { r with rt := rt34 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "bytes" r = .ok g35 { r with rt := rt36 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "bytearray" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok none ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (isFunction (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok false ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [arg1, .ref (rt38).heap.size]) [] ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call39) (rt40) = .ok true rt42) →
    ((rt42).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt42) = .ok none rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt43 rt46 rt50 rt52 rt53 rt56 rt58 rt60 rt61 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 g25 g27 call29 g33 arg1 g35 g37 call39 arg0 m44 self45 m47 self48 arg3 g49 call51 a54 fmt55 call57 call59 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e c, (getIterStack e c (arg2) : RM (List Val)) (rt8) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "bytes" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "bytearray" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (isFunction (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [item12, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok true rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "isinstance" r = .ok g33 { r with rt := rt34 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "bytes" r = .ok g35 { r with rt := rt36 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "bytearray" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok none ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (isFunction (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok false ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [arg1, .ref (rt38).heap.size]) [] ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call39) (rt40) = .ok false rt42) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt42) = .ok (m44, self45) rt43) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt43) = .ok (m47, self48) rt46) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "type" r = .ok g49 { r with rt := rt50 }) →
    (methodParts (g49) (rt50) = .ok none (rt50)) →
    (isFunction (g49) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (g49) (withSelf (.null) [arg1]) [] (rt50) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call51) "__name__" (rt52) = .ok a54 rt53) →
    (∀ sv, (a54) ≠ .str sv) →
    (∀ ctx, om.format ctx (a54) .null (rt53) = .ok fmt55 rt56) →
    (methodParts (m47) (rt56) = .ok none (rt56)) →
    (isFunction (m47) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m47) (withSelf (self48) [arg3, .str (String.join (([Val.str "Expected bytes, not ", fmt55] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt56) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (methodParts (m44) (rt58) = .ok none (rt58)) →
    (isFunction (m44) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [call57]) [] (rt58) = .ok call59 rt60) →
    (rt60.pendingExc = .null) →
    ((rt60).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt60) = .ok none rt61) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt61 with pyRecursionRemaining := (rt61).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt43 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 g25 g27 call29 g33 arg1 g35 g37 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (.ref (rt8).heap.size) : RM (List Val)) ({ rt8 with heap := (rt8).heap.push (.tuple ([arg2] : List Val).toArray) }) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "bytes" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "bytearray" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (isFunction (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [item12, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok true rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "isinstance" r = .ok g33 { r with rt := rt34 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "bytes" r = .ok g35 { r with rt := rt36 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "bytearray" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok none ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (isFunction (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok false ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [arg1, .ref (rt38).heap.size]) [] ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call39) (rt40) = .ok true rt42) →
    ((rt42).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt42) = .ok none rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt11 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt34 rt36 rt38 rt40 rt42 rt43 rt46 rt50 rt52 rt53 rt56 rt58 rt60 rt61 : Rt) (g1 arg2 g3 call5 it9 idx10 item12 idx13 g15 g17 call19 g23 g25 g27 call29 g33 arg1 g35 g37 call39 arg0 m44 self45 m47 self48 arg3 g49 call51 a54 fmt55 call57 call59 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_case_py_TestCase__tail_type_check_code) →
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
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "tuple" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg2, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (2 < f.fast.size) →
    (∀ e c, (getIterStack e c (.ref (rt8).heap.size) : RM (List Val)) ({ rt8 with heap := (rt8).heap.push (.tuple ([arg2] : List Val).toArray) }) = .ok [it9, idx10] rt11) →
    (∀ e, (virtualNext e (it9) (idx10) : RM (Option (Val × Val))) (rt11) = .ok (some (item12, idx13)) rt14) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "isinstance" r = .ok g15 { r with rt := rt16 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "str" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g15) (rt18) = .ok none (rt18)) →
    (isFunction (g15) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [item12, g17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "bytes" r = .ok g25 { r with rt := rt26 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "bytearray" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok none ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (isFunction (g23) ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok false ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [item12, .ref (rt28).heap.size]) [] ({ rt28 with heap := (rt28).heap.push (.tuple ([g25, g27] : List Val).toArray) }) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok true rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "isinstance" r = .ok g33 { r with rt := rt34 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt34 → loadGlobal e "bytes" r = .ok g35 { r with rt := rt36 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "bytearray" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok none ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (isFunction (g33) ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok false ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [arg1, .ref (rt38).heap.size]) [] ({ rt38 with heap := (rt38).heap.push (.tuple ([g35, g37] : List Val).toArray) }) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call39) (rt40) = .ok false rt42) →
    (∀ ctx, om.getMethod ctx (arg0) "fail" (rt42) = .ok (m44, self45) rt43) →
    (∀ ctx, om.getMethod ctx (arg0) "_formatMessage" (rt43) = .ok (m47, self48) rt46) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt46 → loadGlobal e "type" r = .ok g49 { r with rt := rt50 }) →
    (methodParts (g49) (rt50) = .ok none (rt50)) →
    (isFunction (g49) (rt50) = .ok false (rt50)) →
    (∀ ctx, om.call ctx (g49) (withSelf (.null) [arg1]) [] (rt50) = .ok call51 rt52) →
    (rt52.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call51) "__name__" (rt52) = .ok a54 rt53) →
    (∀ sv, (a54) ≠ .str sv) →
    (∀ ctx, om.format ctx (a54) .null (rt53) = .ok fmt55 rt56) →
    (methodParts (m47) (rt56) = .ok none (rt56)) →
    (isFunction (m47) (rt56) = .ok false (rt56)) →
    (∀ ctx, om.call ctx (m47) (withSelf (self48) [arg3, .str (String.join (([Val.str "Expected bytes, not ", fmt55] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt56) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (methodParts (m44) (rt58) = .ok none (rt58)) →
    (isFunction (m44) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m44) (withSelf (self45) [call57]) [] (rt58) = .ok call59 rt60) →
    (rt60.pendingExc = .null) →
    ((rt60).pendingExc = .null) →
    (∀ e, (virtualNext e (it9) (idx13) : RM (Option (Val × Val))) (rt60) = .ok none rt61) →
    ∀ fuel : Nat, evalFrame P om (fuel + 58) f none rt = .ok (.none) { rt61 with pyRecursionRemaining := (rt61).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_case_py_TestCase__tail_type_check_wp : w17at_Lib_unittest_case_py_TestCase__tail_type_check_spec := by
  unfold w17at_Lib_unittest_case_py_TestCase__tail_type_check_spec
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
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_loader_py__make_failed_import_test_code : Code :=
{
  name := "_make_failed_import_test"
  qualname := "_make_failed_import_test"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Failed to import test module: ", .str "\n"]
  names := #["traceback", "format_exc", "_make_failed_test", "ImportError"]
  localsplusnames := #["name", "suiteClass", "message"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_loader_py__make_failed_import_test_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py__make_failed_import_test_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.str ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (arg0 g3 a6 call7 g11 g13 call15 arg1 call17 : Val) (cv1 cv9 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py__make_failed_import_test_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.str ctx (arg0) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (.str cv1) rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "traceback" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "format_exc" (rt4) = .ok a6 rt5) →
    (methodParts (a6) (rt5) = .ok none (rt5)) →
    (isFunction (a6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) []) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.str ctx (call7) (rt8) = .ok (.str cv9) rt10) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_make_failed_test" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "ImportError" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str (String.join (([Val.str "Failed to import test module: ", Val.str cv1, Val.str "\n", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g11) (rt16) = .ok none (rt16)) →
    (isFunction (g11) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg0, call15, arg1, .str (String.join (([Val.str "Failed to import test module: ", Val.str cv1, Val.str "\n", Val.str cv9] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call17) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_loader_py__make_failed_import_test_wp : w17at_Lib_unittest_loader_py__make_failed_import_test_spec := by
  unfold w17at_Lib_unittest_loader_py__make_failed_import_test_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code : Code :=
{
  name := "loadTestsFromTestCase"
  qualname := "TestLoader.loadTestsFromTestCase"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Return a suite of all test cases contained in testCaseClass", .str "Test cases should not be derived from TestSuite. Maybe you meant to derive from TestCase?", .str "runTest"]
  names := #["issubclass", "suite", "TestSuite", "TypeError", "case", "TestCase", "FunctionTestCase", "inspect", "isabstract", "getTestCaseNames", "hasattr", "suiteClass", "map"]
  localsplusnames := #["self", "testCaseClass", "testCaseNames", "loaded_suite"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .JUMP_FORWARD, arg := 46 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_LIST, arg := 1 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "issubclass" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt14 rt16 : Rt) (g1 arg1 g3 a6 call7 g11 call13 ev15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "issubclass" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "suite" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TestSuite" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "TypeError" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [.str "Test cases should not be derived from TestSuite. Maybe you meant to derive from TestCase?"]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call13) (Val.null) (rt14) = .error (.exc ev15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev15)) (excFinalRt P { f with instrPtr := 44 } (ev15) (rt16))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt21 rt25 rt27 rt29 : Rt) (g1 arg1 g3 a6 call7 g11 a14 g15 a18 arg0 m22 self23 g24 call26 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "issubclass" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "suite" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TestSuite" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "case" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TestCase" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "case" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "FunctionTestCase" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.contains ctx (.ref (rt17).heap.size) (arg1) ({ rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) }) = .ok true rt20) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "suiteClass" ({ rt20 with heap := (rt20).heap.push (.list ([] : List Val).toArray) }) = .ok (m22, self23) rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "map" r = .ok g24 { r with rt := rt25 }) →
    (methodParts (g24) (rt25) = .ok none (rt25)) →
    (isFunction (g24) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (g24) (withSelf (.null) [arg1, .ref (rt20).heap.size]) [] (rt25) = .ok call26 rt27) →
    (rt27.pendingExc = .null) →
    (methodParts (m22) (rt27) = .ok none (rt27)) →
    (isFunction (m22) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [call26]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (call28) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt22 rt23 rt26 rt28 rt29 rt33 rt35 rt37 : Rt) (g1 arg1 g3 a6 call7 g11 a14 g15 a18 g21 a24 call25 arg0 m30 self31 g32 call34 call36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "issubclass" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "suite" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TestSuite" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "case" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TestCase" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "case" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "FunctionTestCase" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.contains ctx (.ref (rt17).heap.size) (arg1) ({ rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) }) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "inspect" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "isabstract" (rt22) = .ok a24 rt23) →
    (methodParts (a24) (rt23) = .ok none (rt23)) →
    (isFunction (a24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (a24) (withSelf (.null) [arg1]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok true rt28) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "suiteClass" ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok (m30, self31) rt29) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "map" r = .ok g32 { r with rt := rt33 }) →
    (methodParts (g32) (rt33) = .ok none (rt33)) →
    (isFunction (g32) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (g32) (withSelf (.null) [arg1, .ref (rt28).heap.size]) [] (rt33) = .ok call34 rt35) →
    (rt35.pendingExc = .null) →
    (methodParts (m30) (rt35) = .ok none (rt35)) →
    (isFunction (m30) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [call34]) [] (rt35) = .ok call36 rt37) →
    (rt37.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (call36) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt22 rt23 rt26 rt28 rt29 rt33 rt35 rt36 rt40 rt42 rt44 : Rt) (g1 arg1 g3 a6 call7 g11 a14 g15 a18 g21 a24 call25 arg0 m30 self31 call32 m37 self38 g39 call41 call43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "issubclass" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "suite" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TestSuite" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "case" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TestCase" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "case" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "FunctionTestCase" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.contains ctx (.ref (rt17).heap.size) (arg1) ({ rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) }) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "inspect" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "isabstract" (rt22) = .ok a24 rt23) →
    (methodParts (a24) (rt23) = .ok none (rt23)) →
    (isFunction (a24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (a24) (withSelf (.null) [arg1]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok false rt28) →
    (∀ ctx, om.getMethod ctx (arg0) "getTestCaseNames" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [arg1]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call32) (rt33) = .ok true rt35) →
    (∀ ctx, om.getMethod ctx (arg0) "suiteClass" (rt35) = .ok (m37, self38) rt36) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "map" r = .ok g39 { r with rt := rt40 }) →
    (methodParts (g39) (rt40) = .ok none (rt40)) →
    (isFunction (g39) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g39) (withSelf (.null) [arg1, call32]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (methodParts (m37) (rt42) = .ok none (rt42)) →
    (isFunction (m37) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) [call41]) [] (rt42) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (call43) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt22 rt23 rt26 rt28 rt29 rt33 rt35 rt37 rt39 rt41 rt42 rt46 rt48 rt50 : Rt) (g1 arg1 g3 a6 call7 g11 a14 g15 a18 g21 a24 call25 arg0 m30 self31 call32 g36 call38 m43 self44 g45 call47 call49 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "issubclass" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "suite" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TestSuite" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "case" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TestCase" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "case" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "FunctionTestCase" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.contains ctx (.ref (rt17).heap.size) (arg1) ({ rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) }) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "inspect" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "isabstract" (rt22) = .ok a24 rt23) →
    (methodParts (a24) (rt23) = .ok none (rt23)) →
    (isFunction (a24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (a24) (withSelf (.null) [arg1]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok false rt28) →
    (∀ ctx, om.getMethod ctx (arg0) "getTestCaseNames" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [arg1]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call32) (rt33) = .ok false rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "hasattr" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [arg1, .str "runTest"]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call38) (rt39) = .ok true rt41) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "suiteClass" ({ rt41 with heap := (rt41).heap.push (.list ([.str "runTest"] : List Val).toArray) }) = .ok (m43, self44) rt42) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt42 → loadGlobal e "map" r = .ok g45 { r with rt := rt46 }) →
    (methodParts (g45) (rt46) = .ok none (rt46)) →
    (isFunction (g45) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (g45) (withSelf (.null) [arg1, .ref (rt41).heap.size]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (methodParts (m43) (rt48) = .ok none (rt48)) →
    (isFunction (m43) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m43) (withSelf (self44) [call47]) [] (rt48) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (call49) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt20 rt22 rt23 rt26 rt28 rt29 rt33 rt35 rt37 rt39 rt41 rt42 rt46 rt48 rt50 : Rt) (g1 arg1 g3 a6 call7 g11 a14 g15 a18 g21 a24 call25 arg0 m30 self31 call32 g36 call38 m43 self44 g45 call47 call49 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "issubclass" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "suite" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "TestSuite" (rt4) = .ok a6 rt5) →
    (methodParts (g1) (rt5) = .ok none (rt5)) →
    (isFunction (g1) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, a6]) [] (rt5) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "case" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TestCase" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "case" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "FunctionTestCase" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.contains ctx (.ref (rt17).heap.size) (arg1) ({ rt17 with heap := (rt17).heap.push (.tuple ([a14, a18] : List Val).toArray) }) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "inspect" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (g21) "isabstract" (rt22) = .ok a24 rt23) →
    (methodParts (a24) (rt23) = .ok none (rt23)) →
    (isFunction (a24) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (a24) (withSelf (.null) [arg1]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call25) (rt26) = .ok false rt28) →
    (∀ ctx, om.getMethod ctx (arg0) "getTestCaseNames" (rt28) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) [arg1]) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (call32) (rt33) = .ok false rt35) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt35 → loadGlobal e "hasattr" r = .ok g36 { r with rt := rt37 }) →
    (methodParts (g36) (rt37) = .ok none (rt37)) →
    (isFunction (g36) (rt37) = .ok false (rt37)) →
    (∀ ctx, om.call ctx (g36) (withSelf (.null) [arg1, .str "runTest"]) [] (rt37) = .ok call38 rt39) →
    (rt39.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call38) (rt39) = .ok false rt41) →
    (∀ ctx, om.getMethod ctx (arg0) "suiteClass" (rt41) = .ok (m43, self44) rt42) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt42 → loadGlobal e "map" r = .ok g45 { r with rt := rt46 }) →
    (methodParts (g45) (rt46) = .ok none (rt46)) →
    (isFunction (g45) (rt46) = .ok false (rt46)) →
    (∀ ctx, om.call ctx (g45) (withSelf (.null) [arg1, call32]) [] (rt46) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (methodParts (m43) (rt48) = .ok none (rt48)) →
    (isFunction (m43) (rt48) = .ok false (rt48)) →
    (∀ ctx, om.call ctx (m43) (withSelf (self44) [call47]) [] (rt48) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (3 < f.fast.size) →
    ∀ fuel : Nat, evalFrame P om (fuel + 49) f none rt = .ok (call49) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_wp : w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_spec := by
  unfold w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_main_py_TestProgram__print_help_code : Code :=
{
  name := "_print_help"
  qualname := "TestProgram._print_help"
  flags := 134217743
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none, .str "prog"]
  names := #["module", "print", "_main_parser", "format_help", "MAIN_EXAMPLES", "progName", "_discovery_parser", "print_help", "MODULE_EXAMPLES"]
  localsplusnames := #["self", "args", "kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 98 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_MAP, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_main_py_TestProgram__print_help_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__print_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt13 rt15 rt17 rt18 rt21 rt22 rt24 rt26 rt27 rt29 rt33 : Rt) (arg0 a2 g3 a6 m8 self9 call10 call12 g14 g16 a19 mp20 res23 call25 a28 m30 self31 call32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__print_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "print" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_main_parser" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "format_help" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (g3) (rt11) = .ok none (rt11)) →
    (isFunction (g3) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "print" r = .ok g14 { r with rt := rt15 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "MAIN_EXAMPLES" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (arg0) "progName" (rt17) = .ok a19 rt18) →
    (mkDict (rt18) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "prog"), (a19)]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    (∀ ctx, om.binaryOp ctx 6 (g16) (mp20) (rt22) = .ok res23 rt24) →
    (methodParts (g14) (rt24) = .ok none (rt24)) →
    (isFunction (g14) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [res23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_discovery_parser" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.getMethod ctx (a28) "print_help" (rt27) = .ok (m30, self31) rt29) →
    (methodParts (m30) (rt29) = .ok none (rt29)) →
    (isFunction (m30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (m30) (withSelf (self31) []) [] (rt29) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt33 with pyRecursionRemaining := (rt33).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 rt11 rt13 rt15 rt17 rt18 rt21 rt22 rt24 rt26 : Rt) (arg0 a2 g3 a6 m8 self9 call10 call12 g14 g16 a19 mp20 res23 call25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__print_help_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "module" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "print" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_main_parser" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "format_help" (rt5) = .ok (m8, self9) rt7) →
    (methodParts (m8) (rt7) = .ok none (rt7)) →
    (isFunction (m8) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) []) [] (rt7) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (methodParts (g3) (rt11) = .ok none (rt11)) →
    (isFunction (g3) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [call10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "print" r = .ok g14 { r with rt := rt15 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "MODULE_EXAMPLES" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (arg0) "progName" (rt17) = .ok a19 rt18) →
    (mkDict (rt18) = .ok mp20 rt21) →
    (∀ e, (dictFromItems e ([(.str "prog"), (a19)]) (mp20) : RM Unit) (rt21) = .ok () rt22) →
    (∀ ctx, om.binaryOp ctx 6 (g16) (mp20) (rt22) = .ok res23 rt24) →
    (methodParts (g14) (rt24) = .ok none (rt24)) →
    (isFunction (g14) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [res23]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_main_py_TestProgram__print_help_wp : w17at_Lib_unittest_main_py_TestProgram__print_help_spec := by
  unfold w17at_Lib_unittest_main_py_TestProgram__print_help_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_main_py_TestProgram_parseArgs_code (k_2 : Val) (k_3 : Val) : Code :=
{
  name := "parseArgs"
  qualname := "TestProgram.parseArgs"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none, .str "discover", k_2, k_3, .str "__main__"]
  names := #["_initArgParsers", "module", "len", "lower", "_do_discovery", "_main_parser", "parse_args", "tests", "_convert_names", "testNames", "__name__", "defaultTest", "isinstance", "str", "list", "createTests"]
  localsplusnames := #["self", "argv"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 144 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 148 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .JUMP_FORWARD, arg := 35 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 99 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 77 }, { op := .LOAD_GLOBAL, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 26 }, { op := .LOAD_GLOBAL, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 31 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_main_py_TestProgram_parseArgs_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 k_3 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_parseArgs_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "_initArgParsers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt10 rt14 rt16 rt17 rt20 rt21 rt23 rt24 rt28 : Rt) (k_2 k_3 arg0 m2 self3 call4 a7 a9 m11 self12 arg1 res13 call15 a18 a22 m25 self26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_parseArgs_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_initArgParsers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "module" (rt5) = .ok a7 rt6) →
    (a7 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_main_parser" (rt6) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "parse_args" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (k_3) (rt10) = .ok res13 rt14) →
    (methodParts (m11) (rt14) = .ok none (rt14)) →
    (isFunction (m11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [res13, arg0]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "tests" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "defaultTest" (rt20) = .ok a22 rt21) →
    (a22 = .none) →
    (∀ ctx, om.setAttr ctx (arg0) "testNames" (.none) (rt21) = .ok () rt23) →
    (∀ ctx, om.getMethod ctx (arg0) "createTests" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) []) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt10 rt14 rt16 rt17 rt20 rt21 rt24 rt25 rt28 rt30 rt32 rt33 rt35 rt36 rt40 : Rt) (k_2 k_3 arg0 m2 self3 call4 a7 a9 m11 self12 arg1 res13 call15 a18 a22 g23 a26 g27 call29 a34 m37 self38 call39 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_parseArgs_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_initArgParsers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "module" (rt5) = .ok a7 rt6) →
    (a7 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_main_parser" (rt6) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "parse_args" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (k_3) (rt10) = .ok res13 rt14) →
    (methodParts (m11) (rt14) = .ok none (rt14)) →
    (isFunction (m11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [res13, arg0]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "tests" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "defaultTest" (rt20) = .ok a22 rt21) →
    (a22 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (arg0) "defaultTest" (rt24) = .ok a26 rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "str" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) (rt28) = .ok none (rt28)) →
    (isFunction (g23) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [a26, g27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok true rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "defaultTest" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.setAttr ctx (arg0) "testNames" (.ref (rt33).heap.size) ({ rt33 with heap := (rt33).heap.push (.tuple ([a34] : List Val).toArray) }) = .ok () rt35) →
    (∀ ctx, om.getMethod ctx (arg0) "createTests" (rt35) = .ok (m37, self38) rt36) →
    (methodParts (m37) (rt36) = .ok none (rt36)) →
    (isFunction (m37) (rt36) = .ok false (rt36)) →
    (∀ ctx, om.call ctx (m37) (withSelf (self38) []) [] (rt36) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (.none) { rt40 with pyRecursionRemaining := (rt40).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt10 rt14 rt16 rt17 rt20 rt21 rt24 rt25 rt28 rt30 rt32 rt34 rt35 rt38 rt39 rt40 rt44 : Rt) (k_2 k_3 arg0 m2 self3 call4 a7 a9 m11 self12 arg1 res13 call15 a18 a22 g23 a26 g27 call29 g33 a36 call37 m41 self42 call43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_parseArgs_code k_2 k_3) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "_initArgParsers" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "module" (rt5) = .ok a7 rt6) →
    (a7 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_main_parser" (rt6) = .ok a9 rt8) →
    (∀ ctx, om.getMethod ctx (a9) "parse_args" (rt8) = .ok (m11, self12) rt10) →
    (∀ ctx, om.binaryOp ctx 26 (arg1) (k_3) (rt10) = .ok res13 rt14) →
    (methodParts (m11) (rt14) = .ok none (rt14)) →
    (isFunction (m11) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [res13, arg0]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "tests" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "defaultTest" (rt20) = .ok a22 rt21) →
    (a22 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "isinstance" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (arg0) "defaultTest" (rt24) = .ok a26 rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "str" r = .ok g27 { r with rt := rt28 }) →
    (methodParts (g23) (rt28) = .ok none (rt28)) →
    (isFunction (g23) (rt28) = .ok false (rt28)) →
    (∀ ctx, om.call ctx (g23) (withSelf (.null) [a26, g27]) [] (rt28) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call29) (rt30) = .ok false rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "list" r = .ok g33 { r with rt := rt34 }) →
    (∀ ctx, om.getAttr ctx (arg0) "defaultTest" (rt34) = .ok a36 rt35) →
    (methodParts (g33) (rt35) = .ok none (rt35)) →
    (isFunction (g33) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (g33) (withSelf (.null) [a36]) [] (rt35) = .ok call37 rt38) →
    (rt38.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "testNames" (call37) (rt38) = .ok () rt39) →
    (∀ ctx, om.getMethod ctx (arg0) "createTests" (rt39) = .ok (m41, self42) rt40) →
    (methodParts (m41) (rt40) = .ok none (rt40)) →
    (isFunction (m41) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) []) [] (rt40) = .ok call43 rt44) →
    (rt44.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 44) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_main_py_TestProgram_parseArgs_wp : w17at_Lib_unittest_main_py_TestProgram_parseArgs_spec := by
  unfold w17at_Lib_unittest_main_py_TestProgram_parseArgs_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_code (k_0 : Val) (k_7 : Val) (k_17 : Val) (k_18 : Val) : Code :=
{
  name := "_getDiscoveryArgParser"
  qualname := "TestProgram._getDiscoveryArgParser"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[k_0, .str "%s discover", .str "For test discovery all test modules must be importable from the top level directory of the project.", .str "-s", .str "--start-directory", .str "start", .str "Directory to start discovery (`.` default)", k_7, .str "-p", .str "--pattern", .str "pattern", .str "Pattern to match tests (`test*.py` default)", .str "-t", .str "--top-level-directory", .str "top", .str "Top level directory of project (defaults to start directory)", .str "?", k_17, k_18]
  names := #["argparse", "ArgumentParser", "progName", "prog", "epilog", "add_argument", "SUPPRESS"]
  localsplusnames := #["self", "parent", "parser", "arg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_LIST, arg := 1 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL_KW, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_CONST, arg := 5 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 8 }, { op := .LOAD_CONST, arg := 9 }, { op := .LOAD_CONST, arg := 10 }, { op := .LOAD_CONST, arg := 11 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 12 }, { op := .LOAD_CONST, arg := 13 }, { op := .LOAD_CONST, arg := 14 }, { op := .LOAD_CONST, arg := 15 }, { op := .LOAD_CONST, arg := 7 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 18 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 52 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 16 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 17 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_0 k_7 k_17 k_18 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_code k_0 k_7 k_17 k_18) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "argparse" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt12 rt13 rt14 rt19 rt20 rt25 rt26 rt31 rt34 rt35 : Rt) (k_0 k_7 k_17 k_18 g1 a4 arg1 callkw6 arg0 a9 res10 m15 self16 callkw18 m21 self22 callkw24 m27 self28 callkw30 it32 idx33 : Val) (kw5 kw17 kw23 kw29 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_code k_0 k_7 k_17 k_18) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "argparse" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "ArgumentParser" (rt2) = .ok a4 rt3) →
    (kwNames (k_0) ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok kw5 ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) })) →
    (methodParts (a4) ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok none ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) })) →
    (isFunction (a4) ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok false ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.ref (rt3).heap.size]) kw5 ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "progName" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 6 (.str "%s discover") (a9) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.setAttr ctx (callkw6) "prog" (res10) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (callkw6) "epilog" (.str "For test discovery all test modules must be importable from the top level directory of the project.") (rt12) = .ok () rt13) →
    (∀ ctx, om.getMethod ctx (callkw6) "add_argument" (rt13) = .ok (m15, self16) rt14) →
    (kwNames (k_7) (rt14) = .ok kw17 (rt14)) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.str "-s", .str "--start-directory", .str "start", .str "Directory to start discovery (`.` default)"]) kw17 (rt14) = .ok callkw18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callkw6) "add_argument" (rt19) = .ok (m21, self22) rt20) →
    (kwNames (k_7) (rt20) = .ok kw23 (rt20)) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [.str "-p", .str "--pattern", .str "pattern", .str "Pattern to match tests (`test*.py` default)"]) kw23 (rt20) = .ok callkw24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callkw6) "add_argument" (rt25) = .ok (m27, self28) rt26) →
    (kwNames (k_7) (rt26) = .ok kw29 (rt26)) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "-t", .str "--top-level-directory", .str "top", .str "Top level directory of project (defaults to start directory)"]) kw29 (rt26) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e c, (getIterStack e c (k_18) : RM (List Val)) (rt31) = .ok [it32, idx33] rt34) →
    (∀ e, (virtualNext e (it32) (idx33) : RM (Option (Val × Val))) (rt34) = .ok none rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 52) f none rt = .ok (callkw6) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt8 rt11 rt12 rt13 rt14 rt19 rt20 rt25 rt26 rt31 rt34 rt37 rt38 rt42 rt43 rt46 rt47 rt51 rt52 : Rt) (k_0 k_7 k_17 k_18 g1 a4 arg1 callkw6 arg0 a9 res10 m15 self16 callkw18 m21 self22 callkw24 m27 self28 callkw30 it32 idx33 item35 idx36 m39 self40 g41 a44 g45 a48 callkw50 : Val) (kw5 kw17 kw23 kw29 kw49 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_code k_0 k_7 k_17 k_18) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "argparse" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (g1) "ArgumentParser" (rt2) = .ok a4 rt3) →
    (kwNames (k_0) ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok kw5 ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) })) →
    (methodParts (a4) ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok none ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) })) →
    (isFunction (a4) ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok false ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (a4) (withSelf (.null) [.ref (rt3).heap.size]) kw5 ({ rt3 with heap := (rt3).heap.push (.list ([arg1] : List Val).toArray) }) = .ok callkw6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "progName" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.binaryOp ctx 6 (.str "%s discover") (a9) (rt8) = .ok res10 rt11) →
    (∀ ctx, om.setAttr ctx (callkw6) "prog" (res10) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (callkw6) "epilog" (.str "For test discovery all test modules must be importable from the top level directory of the project.") (rt12) = .ok () rt13) →
    (∀ ctx, om.getMethod ctx (callkw6) "add_argument" (rt13) = .ok (m15, self16) rt14) →
    (kwNames (k_7) (rt14) = .ok kw17 (rt14)) →
    (methodParts (m15) (rt14) = .ok none (rt14)) →
    (isFunction (m15) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (m15) (withSelf (self16) [.str "-s", .str "--start-directory", .str "start", .str "Directory to start discovery (`.` default)"]) kw17 (rt14) = .ok callkw18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callkw6) "add_argument" (rt19) = .ok (m21, self22) rt20) →
    (kwNames (k_7) (rt20) = .ok kw23 (rt20)) →
    (methodParts (m21) (rt20) = .ok none (rt20)) →
    (isFunction (m21) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (m21) (withSelf (self22) [.str "-p", .str "--pattern", .str "pattern", .str "Pattern to match tests (`test*.py` default)"]) kw23 (rt20) = .ok callkw24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (callkw6) "add_argument" (rt25) = .ok (m27, self28) rt26) →
    (kwNames (k_7) (rt26) = .ok kw29 (rt26)) →
    (methodParts (m27) (rt26) = .ok none (rt26)) →
    (isFunction (m27) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [.str "-t", .str "--top-level-directory", .str "top", .str "Top level directory of project (defaults to start directory)"]) kw29 (rt26) = .ok callkw30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ e c, (getIterStack e c (k_18) : RM (List Val)) (rt31) = .ok [it32, idx33] rt34) →
    (∀ e, (virtualNext e (it32) (idx33) : RM (Option (Val × Val))) (rt34) = .ok (some (item35, idx36)) rt37) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw6) "add_argument" (rt37) = .ok (m39, self40) rt38) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "argparse" r = .ok g41 { r with rt := rt42 }) →
    (∀ ctx, om.getAttr ctx (g41) "SUPPRESS" (rt42) = .ok a44 rt43) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt43 → loadGlobal e "argparse" r = .ok g45 { r with rt := rt46 }) →
    (∀ ctx, om.getAttr ctx (g45) "SUPPRESS" (rt46) = .ok a48 rt47) →
    (kwNames (k_17) (rt47) = .ok kw49 (rt47)) →
    (methodParts (m39) (rt47) = .ok none (rt47)) →
    (isFunction (m39) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [item35, .str "?", a44, a48]) kw49 (rt47) = .ok callkw50 rt51) →
    (rt51.pendingExc = .null) →
    ((rt51).pendingExc = .null) →
    (∀ e, (virtualNext e (it32) (idx36) : RM (Option (Val × Val))) (rt51) = .ok none rt52) →
    ∀ fuel : Nat, evalFrame P om (fuel + 66) f none rt = .ok (callkw6) { rt52 with pyRecursionRemaining := (rt52).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_wp : w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_spec := by
  unfold w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_main_py_TestProgram__do_discovery_code (k_2 : Val) : Code :=
{
  name := "_do_discovery"
  qualname := "TestProgram._do_discovery"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str ".", .str "test*.py", k_2]
  names := #["start", "pattern", "top", "_discovery_parser", "_initArgParsers", "parse_args", "createTests"]
  localsplusnames := #["self", "argv", "Loader"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .POP_JUMP_IF_NONE, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_main_py_TestProgram__do_discovery_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__do_discovery_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.setAttr ctx (arg0) "start" (.str ".") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt9 : Rt) (k_2 arg0 arg1 m5 self6 arg2 callkw8 : Val) (kw7 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__do_discovery_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "start" (.str ".") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "pattern" (.str "test*.py") (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "top" (.none) (rt2) = .ok () rt3) →
    (arg1 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "createTests" (rt3) = .ok (m5, self6) rt4) →
    (kwNames (k_2) (rt4) = .ok kw7 (rt4)) →
    (methodParts (m5) (rt4) = .ok none (rt4)) →
    (isFunction (m5) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (m5) (withSelf (self6) [.bool true, arg2]) kw7 (rt4) = .ok callkw8 rt9) →
    (rt9.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt6 rt10 rt11 rt13 rt17 rt18 rt23 : Rt) (k_2 arg0 arg1 a5 m7 self8 call9 a12 m14 self15 call16 m19 self20 arg2 callkw22 : Val) (kw21 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__do_discovery_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "start" (.str ".") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "pattern" (.str "test*.py") (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "top" (.none) (rt2) = .ok () rt3) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_discovery_parser" (rt3) = .ok a5 rt4) →
    (a5 = .none) →
    (∀ ctx, om.getMethod ctx (arg0) "_initArgParsers" (rt4) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) []) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_discovery_parser" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "parse_args" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg1, arg0]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "createTests" (rt17) = .ok (m19, self20) rt18) →
    (kwNames (k_2) (rt18) = .ok kw21 (rt18)) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [.bool true, arg2]) kw21 (rt18) = .ok callkw22 rt23) →
    (rt23.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt2 rt3 rt4 rt6 rt8 rt12 rt13 rt18 : Rt) (k_2 arg0 arg1 a5 a7 m9 self10 call11 m14 self15 arg2 callkw17 : Val) (kw16 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram__do_discovery_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.setAttr ctx (arg0) "start" (.str ".") ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok () rt1) →
    (∀ ctx, om.setAttr ctx (arg0) "pattern" (.str "test*.py") (rt1) = .ok () rt2) →
    (∀ ctx, om.setAttr ctx (arg0) "top" (.none) (rt2) = .ok () rt3) →
    (arg1 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_discovery_parser" (rt3) = .ok a5 rt4) →
    (a5 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_discovery_parser" (rt4) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "parse_args" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg1, arg0]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "createTests" (rt12) = .ok (m14, self15) rt13) →
    (kwNames (k_2) (rt13) = .ok kw16 (rt13)) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [.bool true, arg2]) kw16 (rt13) = .ok callkw17 rt18) →
    (rt18.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_main_py_TestProgram__do_discovery_wp : w17at_Lib_unittest_main_py_TestProgram__do_discovery_spec := by
  unfold w17at_Lib_unittest_main_py_TestProgram__do_discovery_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_main_py_TestProgram_runTests_code (k_1 : Val) (k_2 : Val) : Code :=
{
  name := "runTests"
  qualname := "TestProgram.runTests"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.none, k_1, k_2]
  names := #["catchbreak", "installHandler", "testRunner", "runner", "TextTestRunner", "isinstance", "type", "verbosity", "failfast", "buffer", "warnings", "tb_locals", "durations", "TypeError", "run", "test", "result", "exit", "wasSuccessful", "sys", "testsRun", "len", "skipped", "_NO_TESTS_EXITCODE"]
  localsplusnames := #["self", "testRunner"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 87 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .NOP, arg := 0 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL_KW, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .JUMP_FORWARD, arg := 12 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 172 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 43 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 38 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL_KW, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 42 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .POP_EXCEPT, arg := 0 }, { op := .EXTENDED_ARG, arg := 1 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 76 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[193, 35, 65, 19, 70, 34, 0, 198, 34, 65, 8, 71, 46, 3, 199, 42, 1, 71, 49, 0, 199, 45, 1, 71, 46, 3, 199, 46, 3, 71, 49, 0, 199, 49, 27, 72, 16, 3, 200, 15, 1, 72, 16, 3]
}

def w17at_Lib_unittest_main_py_TestProgram_runTests_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 k_2 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt26 rt29 rt31 rt33 rt35 rt37 rt39 rt43 rt44 rt47 rt50 rt51 rt52 rt55 : Rt) (k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g16 a19 g20 call22 m27 self28 a30 a32 a34 a36 a38 a40 callkw42 m45 self46 a48 call49 a53 : Val) (kw41 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "installHandler" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "runner" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TextTestRunner" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "testRunner" (a14) (rt13) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "isinstance" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt17) = .ok a19 rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g16) (rt21) = .ok none (rt21)) →
    (isFunction (g16) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [a19, g20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok true rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt25) = .ok (m27, self28) rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt26) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt29) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt35) = .ok a38 rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt37) = .ok a40 rt39) →
    (kwNames (k_1) (rt39) = .ok kw41 (rt39)) →
    (methodParts (m27) (rt39) = .ok none (rt39)) →
    (isFunction (m27) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a30, a32, a34, a36, a38, a40]) kw41 (rt39) = .ok callkw42 rt43) →
    (rt43.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw42) "run" (rt43) = .ok (m45, self46) rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt44) = .ok a48 rt47) →
    (methodParts (m45) (rt47) = .ok none (rt47)) →
    (isFunction (m45) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) [a48]) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call49) (rt50) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.isTrue ctx (a53) (rt52) = .ok false rt55) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt26 rt28 rt31 rt34 rt35 rt36 rt39 : Rt) (k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g16 a19 g20 call22 a27 m29 self30 a32 call33 a37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "installHandler" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "runner" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TextTestRunner" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "testRunner" (a14) (rt13) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "isinstance" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt17) = .ok a19 rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g16) (rt21) = .ok none (rt21)) →
    (isFunction (g16) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [a19, g20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok false rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt25) = .ok a27 rt26) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (a27) "run" (rt26) = .ok (m29, self30) rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt28) = .ok a32 rt31) →
    (methodParts (m29) (rt31) = .ok none (rt31)) →
    (isFunction (m29) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m29) (withSelf (self30) [a32]) [] (rt31) = .ok call33 rt34) →
    (rt34.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call33) (rt34) = .ok () rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.isTrue ctx (a37) (rt36) = .ok false rt39) →
    ∀ fuel : Nat, evalFrame P om (fuel + 41) f none rt = .ok (.none) { rt39 with pyRecursionRemaining := (rt39).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt16 rt18 rt20 rt21 rt24 rt26 rt28 rt30 rt32 rt34 rt38 rt39 rt42 rt45 rt46 rt47 rt50 : Rt) (k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g15 call17 m22 self23 a25 a27 a29 a31 a33 a35 callkw37 m40 self41 a43 call44 a48 : Val) (kw36 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "installHandler" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (a10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "isinstance" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g11) (rt16) = .ok none (rt16)) →
    (isFunction (g11) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [a14, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt21) = .ok a25 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt24) = .ok a27 rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt26) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt28) = .ok a31 rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt30) = .ok a33 rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt32) = .ok a35 rt34) →
    (kwNames (k_1) (rt34) = .ok kw36 (rt34)) →
    (methodParts (m22) (rt34) = .ok none (rt34)) →
    (isFunction (m22) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [a25, a27, a29, a31, a33, a35]) kw36 (rt34) = .ok callkw37 rt38) →
    (rt38.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw37) "run" (rt38) = .ok (m40, self41) rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt39) = .ok a43 rt42) →
    (methodParts (m40) (rt42) = .ok none (rt42)) →
    (isFunction (m40) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [a43]) [] (rt42) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call44) (rt45) = .ok () rt46) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt46) = .ok a48 rt47) →
    (∀ ctx, om.isTrue ctx (a48) (rt47) = .ok false rt50) →
    ∀ fuel : Nat, evalFrame P om (fuel + 54) f none rt = .ok (.none) { rt50 with pyRecursionRemaining := (rt50).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt16 rt18 rt20 rt21 rt23 rt26 rt29 rt30 rt31 rt34 : Rt) (k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g15 call17 a22 m24 self25 a27 call28 a32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "installHandler" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (a10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "isinstance" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g11) (rt16) = .ok none (rt16)) →
    (isFunction (g11) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [a14, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt20) = .ok a22 rt21) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (a22) "run" (rt21) = .ok (m24, self25) rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt23) = .ok a27 rt26) →
    (methodParts (m24) (rt26) = .ok none (rt26)) →
    (isFunction (m24) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (m24) (withSelf (self25) [a27]) [] (rt26) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call28) (rt29) = .ok () rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.isTrue ctx (a32) (rt31) = .ok false rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 36) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt11 rt13 rt14 rt17 rt19 rt21 rt22 rt25 rt27 rt29 rt31 rt33 rt35 rt39 rt40 rt43 rt46 rt47 rt48 rt51 : Rt) (k_1 k_2 arg0 a2 a6 g7 a10 g12 a15 g16 call18 m23 self24 a26 a28 a30 a32 a34 a36 callkw38 m41 self42 a44 call45 a49 : Val) (kw37 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "runner" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "TextTestRunner" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "testRunner" (a10) (rt9) = .ok () rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "isinstance" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt13) = .ok a15 rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g12) (rt17) = .ok none (rt17)) →
    (isFunction (g12) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [a15, g16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok true rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt21) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt22) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt29) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt33) = .ok a36 rt35) →
    (kwNames (k_1) (rt35) = .ok kw37 (rt35)) →
    (methodParts (m23) (rt35) = .ok none (rt35)) →
    (isFunction (m23) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [a26, a28, a30, a32, a34, a36]) kw37 (rt35) = .ok callkw38 rt39) →
    (rt39.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw38) "run" (rt39) = .ok (m41, self42) rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt40) = .ok a44 rt43) →
    (methodParts (m41) (rt43) = .ok none (rt43)) →
    (isFunction (m41) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [a44]) [] (rt43) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call45) (rt46) = .ok () rt47) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.isTrue ctx (a49) (rt48) = .ok false rt51) →
    ∀ fuel : Nat, evalFrame P om (fuel + 55) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt11 rt13 rt14 rt17 rt19 rt21 rt22 rt24 rt27 rt30 rt31 rt32 rt35 : Rt) (k_1 k_2 arg0 a2 a6 g7 a10 g12 a15 g16 call18 a23 m25 self26 a28 call29 a33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "runner" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "TextTestRunner" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "testRunner" (a10) (rt9) = .ok () rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "isinstance" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt13) = .ok a15 rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g12) (rt17) = .ok none (rt17)) →
    (isFunction (g12) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [a15, g16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok false rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt21) = .ok a23 rt22) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (a23) "run" (rt22) = .ok (m25, self26) rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt24) = .ok a28 rt27) →
    (methodParts (m25) (rt27) = .ok none (rt27)) →
    (isFunction (m25) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [a28]) [] (rt27) = .ok call29 rt30) →
    (rt30.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call29) (rt30) = .ok () rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.isTrue ctx (a33) (rt32) = .ok false rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt14 rt16 rt17 rt20 rt22 rt24 rt26 rt28 rt30 rt34 rt35 rt38 rt41 rt42 rt43 rt46 : Rt) (k_1 k_2 arg0 a2 a6 g7 a10 g11 call13 m18 self19 a21 a23 a25 a27 a29 a31 callkw33 m36 self37 a39 call40 a44 : Val) (kw32 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt4) = .ok a6 rt5) →
    (a6 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "type" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g7) (rt12) = .ok none (rt12)) →
    (isFunction (g7) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [a10, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt16) = .ok (m18, self19) rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt17) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt22) = .ok a25 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt24) = .ok a27 rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt26) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt28) = .ok a31 rt30) →
    (kwNames (k_1) (rt30) = .ok kw32 (rt30)) →
    (methodParts (m18) (rt30) = .ok none (rt30)) →
    (isFunction (m18) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [a21, a23, a25, a27, a29, a31]) kw32 (rt30) = .ok callkw33 rt34) →
    (rt34.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw33) "run" (rt34) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt35) = .ok a39 rt38) →
    (methodParts (m36) (rt38) = .ok none (rt38)) →
    (isFunction (m36) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [a39]) [] (rt38) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call40) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.isTrue ctx (a44) (rt43) = .ok false rt46) →
    ∀ fuel : Nat, evalFrame P om (fuel + 50) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt17 rt18 rt21 rt23 rt25 rt26 rt29 rt31 rt33 rt35 rt37 rt39 rt43 rt44 rt47 rt50 rt51 rt52 rt55 rt56 rt58 rt62 rt64 rt66 rt67 rt70 : Rt) (k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g16 a19 g20 call22 m27 self28 a30 a32 a34 a36 a38 a40 callkw42 m45 self46 a48 call49 a53 a57 m59 self60 call61 g65 a68 call69 : Val) (kw41 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "installHandler" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (a10 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "runner" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "TextTestRunner" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "testRunner" (a14) (rt13) = .ok () rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "isinstance" r = .ok g16 { r with rt := rt17 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt17) = .ok a19 rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g16) (rt21) = .ok none (rt21)) →
    (isFunction (g16) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g16) (withSelf (.null) [a19, g20]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call22) (rt23) = .ok true rt25) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt25) = .ok (m27, self28) rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt26) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt29) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt33) = .ok a36 rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt35) = .ok a38 rt37) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt37) = .ok a40 rt39) →
    (kwNames (k_1) (rt39) = .ok kw41 (rt39)) →
    (methodParts (m27) (rt39) = .ok none (rt39)) →
    (isFunction (m27) (rt39) = .ok false (rt39)) →
    (∀ ctx, om.call ctx (m27) (withSelf (self28) [a30, a32, a34, a36, a38, a40]) kw41 (rt39) = .ok callkw42 rt43) →
    (rt43.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw42) "run" (rt43) = .ok (m45, self46) rt44) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt44) = .ok a48 rt47) →
    (methodParts (m45) (rt47) = .ok none (rt47)) →
    (isFunction (m45) (rt47) = .ok false (rt47)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) [a48]) [] (rt47) = .ok call49 rt50) →
    (rt50.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call49) (rt50) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.isTrue ctx (a53) (rt52) = .ok true rt55) →
    (∀ ctx, om.getAttr ctx (arg0) "result" (rt55) = .ok a57 rt56) →
    (∀ ctx, om.getMethod ctx (a57) "wasSuccessful" (rt56) = .ok (m59, self60) rt58) →
    (methodParts (m59) (rt58) = .ok none (rt58)) →
    (isFunction (m59) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (m59) (withSelf (self60) []) [] (rt58) = .ok call61 rt62) →
    (rt62.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call61) (rt62) = .ok false rt64) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt64 → loadGlobal e "sys" r = .ok g65 { r with rt := rt66 }) →
    (∀ ctx, om.getAttr ctx (g65) "exit" (rt66) = .ok a68 rt67) →
    (methodParts (a68) (rt67) = .ok none (rt67)) →
    (isFunction (a68) (rt67) = .ok false (rt67)) →
    (∀ ctx, om.call ctx (a68) (withSelf (.null) [Val.int 1]) [] (rt67) = .ok call69 rt70) →
    (rt70.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 73) f none rt = .ok (.none) { rt70 with pyRecursionRemaining := (rt70).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt9 rt12 rt13 rt16 rt18 rt20 rt21 rt24 rt26 rt28 rt30 rt32 rt34 rt38 rt39 rt42 rt45 rt46 rt47 rt50 rt51 rt53 rt57 rt59 rt61 rt62 rt65 : Rt) (k_1 k_2 arg0 a2 g5 call7 a10 g11 a14 g15 call17 m22 self23 a25 a27 a29 a31 a33 a35 callkw37 m40 self41 a43 call44 a48 a52 m54 self55 call56 g60 a63 call64 : Val) (kw36 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "installHandler" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) []) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (a10 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "isinstance" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt12) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g11) (rt16) = .ok none (rt16)) →
    (isFunction (g11) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [a14, g15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt20) = .ok (m22, self23) rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt21) = .ok a25 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt24) = .ok a27 rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt26) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt28) = .ok a31 rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt30) = .ok a33 rt32) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt32) = .ok a35 rt34) →
    (kwNames (k_1) (rt34) = .ok kw36 (rt34)) →
    (methodParts (m22) (rt34) = .ok none (rt34)) →
    (isFunction (m22) (rt34) = .ok false (rt34)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [a25, a27, a29, a31, a33, a35]) kw36 (rt34) = .ok callkw37 rt38) →
    (rt38.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw37) "run" (rt38) = .ok (m40, self41) rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt39) = .ok a43 rt42) →
    (methodParts (m40) (rt42) = .ok none (rt42)) →
    (isFunction (m40) (rt42) = .ok false (rt42)) →
    (∀ ctx, om.call ctx (m40) (withSelf (self41) [a43]) [] (rt42) = .ok call44 rt45) →
    (rt45.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call44) (rt45) = .ok () rt46) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt46) = .ok a48 rt47) →
    (∀ ctx, om.isTrue ctx (a48) (rt47) = .ok true rt50) →
    (∀ ctx, om.getAttr ctx (arg0) "result" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.getMethod ctx (a52) "wasSuccessful" (rt51) = .ok (m54, self55) rt53) →
    (methodParts (m54) (rt53) = .ok none (rt53)) →
    (isFunction (m54) (rt53) = .ok false (rt53)) →
    (∀ ctx, om.call ctx (m54) (withSelf (self55) []) [] (rt53) = .ok call56 rt57) →
    (rt57.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call56) (rt57) = .ok false rt59) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt59 → loadGlobal e "sys" r = .ok g60 { r with rt := rt61 }) →
    (∀ ctx, om.getAttr ctx (g60) "exit" (rt61) = .ok a63 rt62) →
    (methodParts (a63) (rt62) = .ok none (rt62)) →
    (isFunction (a63) (rt62) = .ok false (rt62)) →
    (∀ ctx, om.call ctx (a63) (withSelf (.null) [Val.int 1]) [] (rt62) = .ok call64 rt65) →
    (rt65.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 68) f none rt = .ok (.none) { rt65 with pyRecursionRemaining := (rt65).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt11 rt13 rt14 rt17 rt19 rt21 rt22 rt25 rt27 rt29 rt31 rt33 rt35 rt39 rt40 rt43 rt46 rt47 rt48 rt51 rt52 rt54 rt58 rt60 rt62 rt63 rt66 : Rt) (k_1 k_2 arg0 a2 a6 g7 a10 g12 a15 g16 call18 m23 self24 a26 a28 a30 a32 a34 a36 callkw38 m41 self42 a44 call45 a49 a53 m55 self56 call57 g61 a64 call65 : Val) (kw37 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt4) = .ok a6 rt5) →
    (a6 = .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "runner" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "TextTestRunner" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (arg0) "testRunner" (a10) (rt9) = .ok () rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "isinstance" r = .ok g12 { r with rt := rt13 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt13) = .ok a15 rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g16 { r with rt := rt17 }) →
    (methodParts (g12) (rt17) = .ok none (rt17)) →
    (isFunction (g12) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (g12) (withSelf (.null) [a15, g16]) [] (rt17) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok true rt21) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt21) = .ok (m23, self24) rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt22) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt27) = .ok a30 rt29) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt29) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt33) = .ok a36 rt35) →
    (kwNames (k_1) (rt35) = .ok kw37 (rt35)) →
    (methodParts (m23) (rt35) = .ok none (rt35)) →
    (isFunction (m23) (rt35) = .ok false (rt35)) →
    (∀ ctx, om.call ctx (m23) (withSelf (self24) [a26, a28, a30, a32, a34, a36]) kw37 (rt35) = .ok callkw38 rt39) →
    (rt39.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw38) "run" (rt39) = .ok (m41, self42) rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt40) = .ok a44 rt43) →
    (methodParts (m41) (rt43) = .ok none (rt43)) →
    (isFunction (m41) (rt43) = .ok false (rt43)) →
    (∀ ctx, om.call ctx (m41) (withSelf (self42) [a44]) [] (rt43) = .ok call45 rt46) →
    (rt46.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call45) (rt46) = .ok () rt47) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt47) = .ok a49 rt48) →
    (∀ ctx, om.isTrue ctx (a49) (rt48) = .ok true rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "result" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.getMethod ctx (a53) "wasSuccessful" (rt52) = .ok (m55, self56) rt54) →
    (methodParts (m55) (rt54) = .ok none (rt54)) →
    (isFunction (m55) (rt54) = .ok false (rt54)) →
    (∀ ctx, om.call ctx (m55) (withSelf (self56) []) [] (rt54) = .ok call57 rt58) →
    (rt58.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call57) (rt58) = .ok false rt60) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt60 → loadGlobal e "sys" r = .ok g61 { r with rt := rt62 }) →
    (∀ ctx, om.getAttr ctx (g61) "exit" (rt62) = .ok a64 rt63) →
    (methodParts (a64) (rt63) = .ok none (rt63)) →
    (isFunction (a64) (rt63) = .ok false (rt63)) →
    (∀ ctx, om.call ctx (a64) (withSelf (.null) [Val.int 1]) [] (rt63) = .ok call65 rt66) →
    (rt66.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 69) f none rt = .ok (.none) { rt66 with pyRecursionRemaining := (rt66).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt14 rt16 rt17 rt20 rt22 rt24 rt26 rt28 rt30 rt34 rt35 rt38 rt41 rt42 rt43 rt46 rt47 rt49 rt53 rt55 rt57 rt58 rt61 : Rt) (k_1 k_2 arg0 a2 a6 g7 a10 g11 call13 m18 self19 a21 a23 a25 a27 a29 a31 callkw33 m36 self37 a39 call40 a44 a48 m50 self51 call52 g56 a59 call60 : Val) (kw32 : List String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_main_py_TestProgram_runTests_code k_1 k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "catchbreak" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt4) = .ok a6 rt5) →
    (a6 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (arg0) "testRunner" (rt8) = .ok a10 rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "type" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g7) (rt12) = .ok none (rt12)) →
    (isFunction (g7) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [a10, g11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ ctx, om.getMethod ctx (arg0) "testRunner" (rt16) = .ok (m18, self19) rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "verbosity" (rt17) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "failfast" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.getAttr ctx (arg0) "buffer" (rt22) = .ok a25 rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "warnings" (rt24) = .ok a27 rt26) →
    (∀ ctx, om.getAttr ctx (arg0) "tb_locals" (rt26) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (arg0) "durations" (rt28) = .ok a31 rt30) →
    (kwNames (k_1) (rt30) = .ok kw32 (rt30)) →
    (methodParts (m18) (rt30) = .ok none (rt30)) →
    (isFunction (m18) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [a21, a23, a25, a27, a29, a31]) kw32 (rt30) = .ok callkw33 rt34) →
    (rt34.pendingExc = .null) →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (callkw33) "run" (rt34) = .ok (m36, self37) rt35) →
    (∀ ctx, om.getAttr ctx (arg0) "test" (rt35) = .ok a39 rt38) →
    (methodParts (m36) (rt38) = .ok none (rt38)) →
    (isFunction (m36) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m36) (withSelf (self37) [a39]) [] (rt38) = .ok call40 rt41) →
    (rt41.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "result" (call40) (rt41) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "exit" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.isTrue ctx (a44) (rt43) = .ok true rt46) →
    (∀ ctx, om.getAttr ctx (arg0) "result" (rt46) = .ok a48 rt47) →
    (∀ ctx, om.getMethod ctx (a48) "wasSuccessful" (rt47) = .ok (m50, self51) rt49) →
    (methodParts (m50) (rt49) = .ok none (rt49)) →
    (isFunction (m50) (rt49) = .ok false (rt49)) →
    (∀ ctx, om.call ctx (m50) (withSelf (self51) []) [] (rt49) = .ok call52 rt53) →
    (rt53.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call52) (rt53) = .ok false rt55) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt55 → loadGlobal e "sys" r = .ok g56 { r with rt := rt57 }) →
    (∀ ctx, om.getAttr ctx (g56) "exit" (rt57) = .ok a59 rt58) →
    (methodParts (a59) (rt58) = .ok none (rt58)) →
    (isFunction (a59) (rt58) = .ok false (rt58)) →
    (∀ ctx, om.call ctx (a59) (withSelf (.null) [Val.int 1]) [] (rt58) = .ok call60 rt61) →
    (rt61.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 64) f none rt = .ok (.none) { rt61 with pyRecursionRemaining := (rt61).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_main_py_TestProgram_runTests_wp : w17at_Lib_unittest_main_py_TestProgram_runTests_spec := by
  unfold w17at_Lib_unittest_main_py_TestProgram_runTests_spec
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
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py__is_async_obj_code : Code :=
{
  name := "_is_async_obj"
  qualname := "_is_async_obj"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.bool false, .str "__func__"]
  names := #["_is_instance_mock", "isinstance", "AsyncMock", "hasattr", "getattr", "iscoroutinefunction", "inspect", "isawaitable"]
  localsplusnames := #["obj"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_mock_py__is_async_obj_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg0 call3 g7 g9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "AsyncMock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.bool false) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (g1 arg0 call3 g7 call9 g13 call15 g17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, .str "__func__"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "getattr" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg0, .str "__func__"]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "iscoroutinefunction" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [call15]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok true rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (call19) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt25 rt28 : Rt) (g1 arg0 call3 g7 call9 g13 call15 g17 call19 g23 a26 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, .str "__func__"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "getattr" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg0, .str "__func__"]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "iscoroutinefunction" r = .ok g17 { r with rt := rt18 }) →
    (methodParts (g17) (rt18) = .ok none (rt18)) →
    (isFunction (g17) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [call15]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call19) (rt20) = .ok false rt22) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "inspect" r = .ok g23 { r with rt := rt24 }) →
    (∀ ctx, om.getAttr ctx (g23) "isawaitable" (rt24) = .ok a26 rt25) →
    (methodParts (a26) (rt25) = .ok none (rt25)) →
    (isFunction (a26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (a26) (withSelf (.null) [call15]) [] (rt25) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call27) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (g1 arg0 call3 g7 call9 g13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, .str "__func__"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "iscoroutinefunction" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg0]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call15) { rt18 with pyRecursionRemaining := (rt18).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt24 : Rt) (g1 arg0 call3 g7 call9 g13 call15 g19 a22 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "hasattr" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, .str "__func__"]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "iscoroutinefunction" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg0]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "inspect" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.getAttr ctx (g19) "isawaitable" (rt20) = .ok a22 rt21) →
    (methodParts (a22) (rt21) = .ok none (rt21)) →
    (isFunction (a22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (a22) (withSelf (.null) [arg0]) [] (rt21) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call23) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 : Rt) (g1 arg0 call3 g7 g9 call11 g15 call17 g21 call23 g25 call27 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "AsyncMock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0, .str "__func__"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "getattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg0, .str "__func__"]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "iscoroutinefunction" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [call23]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok true rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (call27) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 rt32 rt33 rt36 : Rt) (g1 arg0 call3 g7 g9 call11 g15 call17 g21 call23 g25 call27 g31 a34 call35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "AsyncMock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0, .str "__func__"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "getattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg0, .str "__func__"]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (0 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "iscoroutinefunction" r = .ok g25 { r with rt := rt26 }) →
    (methodParts (g25) (rt26) = .ok none (rt26)) →
    (isFunction (g25) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g25) (withSelf (.null) [call23]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call27) (rt28) = .ok false rt30) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "inspect" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (g31) "isawaitable" (rt32) = .ok a34 rt33) →
    (methodParts (a34) (rt33) = .ok none (rt33)) →
    (isFunction (a34) (rt33) = .ok false (rt33)) →
    (∀ ctx, om.call ctx (a34) (withSelf (.null) [call23]) [] (rt33) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (call35) { rt36 with pyRecursionRemaining := (rt36).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 : Rt) (g1 arg0 call3 g7 g9 call11 g15 call17 g21 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "AsyncMock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0, .str "__func__"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "iscoroutinefunction" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg0]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok true rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (call23) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt29 rt32 : Rt) (g1 arg0 call3 g7 g9 call11 g15 call17 g21 call23 g27 a30 call31 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__is_async_obj_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_is_instance_mock" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call3) (rt4) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "isinstance" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "AsyncMock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g7) (rt10) = .ok none (rt10)) →
    (isFunction (g7) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0, g9]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "hasattr" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0, .str "__func__"]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "iscoroutinefunction" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg0]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call23) (rt24) = .ok false rt26) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt26 → loadGlobal e "inspect" r = .ok g27 { r with rt := rt28 }) →
    (∀ ctx, om.getAttr ctx (g27) "isawaitable" (rt28) = .ok a30 rt29) →
    (methodParts (a30) (rt29) = .ok none (rt29)) →
    (isFunction (a30) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (a30) (withSelf (.null) [arg0]) [] (rt29) = .ok call31 rt32) →
    (rt32.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (call31) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__is_async_obj_wp : w17at_Lib_unittest_mock_py__is_async_obj_spec := by
  unfold w17at_Lib_unittest_mock_py__is_async_obj_spec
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


def w17at_Lib_unittest_mock_py__copy_func_details_code (k_1 : Val) : Code :=
{
  name := "_copy_func_details"
  qualname := "_copy_func_details"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 10
  consts := #[.str "__name__", k_1]
  names := #["setattr", "getattr", "AttributeError"]
  localsplusnames := #["func", "funcopy", "attribute"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD, arg := 45 }, { op := .CACHE, arg := 0 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[137, 21, 36, 4, 164, 11, 51, 7, 178, 1, 51, 7]
}

def w17at_Lib_unittest_mock_py__copy_func_details_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__copy_func_details_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e c, (getIterStack e c (k_1) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (k_1 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__copy_func_details_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e c, (getIterStack e c (k_1) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt10 rt12 rt14 rt15 : Rt) (k_1 it1 idx2 item4 idx5 g7 arg1 g9 arg0 call11 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__copy_func_details_code k_1) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e c, (getIterStack e c (k_1) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "setattr" r = .ok g7 { r with rt := rt8 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "getattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, item4]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (g7) (rt12) = .ok none (rt12)) →
    (isFunction (g7) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg1, item4, call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ((rt14).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt14) = .ok none rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 19) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__copy_func_details_wp : w17at_Lib_unittest_mock_py__copy_func_details_spec := by
  unfold w17at_Lib_unittest_mock_py__copy_func_details_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py__callable_code : Code :=
{
  name := "_callable"
  qualname := "_callable"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.bool true, .str "__call__"]
  names := #["isinstance", "type", "staticmethod", "classmethod", "MethodType", "_callable", "__func__", "getattr"]
  localsplusnames := #["obj"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_mock_py__callable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (g1 arg0 g3 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (.bool true) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt23 rt26 : Rt) (g1 arg0 g3 call5 g9 g11 g13 g15 call17 g21 a24 call25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "staticmethod" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "classmethod" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "MethodType" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g9) ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok none ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) })) →
    (isFunction (g9) ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok false ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .ref (rt16).heap.size]) [] ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_callable" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (arg0) "__func__" (rt22) = .ok a24 rt23) →
    (methodParts (g21) (rt23) = .ok none (rt23)) →
    (isFunction (g21) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [a24]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (call25) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 : Rt) (g1 arg0 g3 call5 g9 g11 g13 g15 call17 g21 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "staticmethod" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "classmethod" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "MethodType" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g9) ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok none ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) })) →
    (isFunction (g9) ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok false ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .ref (rt16).heap.size]) [] ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "getattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg0, .str "__call__", .none]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (call23 = .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.bool false) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 : Rt) (g1 arg0 g3 call5 g9 g11 g13 g15 call17 g21 call23 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "isinstance" r = .ok g9 { r with rt := rt10 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "staticmethod" r = .ok g11 { r with rt := rt12 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "classmethod" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "MethodType" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g9) ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok none ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) })) →
    (isFunction (g9) ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok false ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) })) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .ref (rt16).heap.size]) [] ({ rt16 with heap := (rt16).heap.push (.tuple ([g11, g13, g15] : List Val).toArray) }) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "getattr" r = .ok g21 { r with rt := rt22 }) →
    (methodParts (g21) (rt22) = .ok none (rt22)) →
    (isFunction (g21) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [arg0, .str "__call__", .none]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (call23 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.bool true) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__callable_wp : w17at_Lib_unittest_mock_py__callable_spec := by
  unfold w17at_Lib_unittest_mock_py__callable_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py__instance_callable_code : Code :=
{
  name := "_instance_callable"
  qualname := "_instance_callable"
  flags := 67108867
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Given an object, return True if the object is callable.\nFor classes, return True if instances would be callable.", .str "__call__"]
  names := #["isinstance", "type", "getattr", "__mro__", "__dict__", "get"]
  localsplusnames := #["obj", "base"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IS_OP, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_mock_py__instance_callable_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__instance_callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt15 rt16 : Rt) (g1 arg0 g3 call5 a10 res11 it13 idx14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__instance_callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "__mro__" ({ rt8 with heap := (rt8).heap.push (.tuple ([arg0] : List Val).toArray) }) = .ok a10 rt9) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt8).heap.size) (a10) (rt9) = .ok res11 rt12) →
    (∀ e c, (getIterStack e c (res11) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok none rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.bool false) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 : Rt) (g1 arg0 g3 call5 g9 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__instance_callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "getattr" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg0, .str "__call__", .none]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.bool (((if pyIs (rt12) (call11) (.none) then 1 else 0) ^^^ 1) != 0)) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt15 rt18 rt19 rt21 rt25 rt26 : Rt) (g1 arg0 g3 call5 a10 res11 it13 idx14 item16 idx17 a20 m22 self23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__instance_callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "__mro__" ({ rt8 with heap := (rt8).heap.push (.tuple ([arg0] : List Val).toArray) }) = .ok a10 rt9) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt8).heap.size) (a10) (rt9) = .ok res11 rt12) →
    (∀ e c, (getIterStack e c (res11) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item16) "__dict__" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "get" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [.str "__call__"]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (call24 = .none) →
    ((rt25).pendingExc = .null) →
    (∀ e, (virtualNext e (it13) (idx17) : RM (Option (Val × Val))) (rt25) = .ok none rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (.bool false) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt15 rt18 rt19 rt21 rt25 : Rt) (g1 arg0 g3 call5 a10 res11 it13 idx14 item16 idx17 a20 m22 self23 call24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__instance_callable_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "__mro__" ({ rt8 with heap := (rt8).heap.push (.tuple ([arg0] : List Val).toArray) }) = .ok a10 rt9) →
    (∀ ctx, om.binaryOp ctx 0 (.ref (rt8).heap.size) (a10) (rt9) = .ok res11 rt12) →
    (∀ e c, (getIterStack e c (res11) : RM (List Val)) (rt12) = .ok [it13, idx14] rt15) →
    (∀ e, (virtualNext e (it13) (idx14) : RM (Option (Val × Val))) (rt15) = .ok (some (item16, idx17)) rt18) →
    (1 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (item16) "__dict__" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.getMethod ctx (a20) "get" (rt19) = .ok (m22, self23) rt21) →
    (methodParts (m22) (rt21) = .ok none (rt21)) →
    (isFunction (m22) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (m22) (withSelf (self23) [.str "__call__"]) [] (rt21) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (call24 ≠ .none) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.bool true) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__instance_callable_wp : w17at_Lib_unittest_mock_py__instance_callable_spec := by
  unfold w17at_Lib_unittest_mock_py__instance_callable_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code : Code :=
{
  name := "__delattr__"
  qualname := "NonCallableMock.__delattr__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["_all_magics", "type", "__dict__", "delattr", "_mock_children", "get", "_missing", "_safe_super", "NonCallableMock", "__delattr__", "_deleted", "AttributeError"]
  localsplusnames := #["self", "name", "obj"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 66 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 33 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 21 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_GLOBAL, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_SUBSCR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_mock_py_NonCallableMock___delattr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt21 rt24 : Rt) (arg1 g1 g5 arg0 call7 a10 g13 g15 call17 call19 a22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "delattr" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call17, arg1]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.contains ctx (a22) (arg1) (rt21) = .ok false rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt14 rt17 rt19 rt21 rt23 rt24 rt28 rt30 rt31 rt33 rt35 rt36 rt38 : Rt) (arg1 g1 arg0 a6 m8 self9 g10 call12 a15 g18 g20 call22 m25 self26 call27 g29 a32 g34 a37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_missing" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (m8) (rt11) = .ok none (rt11)) →
    (isFunction (m8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.contains ctx (a15) (arg1) (rt14) = .ok true rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_safe_super" r = .ok g18 { r with rt := rt19 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "NonCallableMock" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g18) (rt21) = .ok none (rt21)) →
    (isFunction (g18) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [g20, arg0]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call22) "__delattr__" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg1]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "_missing" r = .ok g29 { r with rt := rt30 }) →
    (((((if pyIs (rt30) (call12) (g29) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.delItem ctx (a32) (arg1) (rt31) = .ok () rt33) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt33 → loadGlobal e "_deleted" r = .ok g34 { r with rt := rt35 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt35) = .ok a37 rt36) →
    (∀ ctx, om.setItem ctx (a37) (arg1) (g34) (rt36) = .ok () rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 43) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt14 rt17 rt19 rt21 rt23 rt24 rt28 rt30 rt32 rt33 rt35 : Rt) (arg1 g1 arg0 a6 m8 self9 g10 call12 a15 g18 g20 call22 m25 self26 call27 g29 g31 a34 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_missing" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (m8) (rt11) = .ok none (rt11)) →
    (isFunction (m8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.contains ctx (a15) (arg1) (rt14) = .ok true rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_safe_super" r = .ok g18 { r with rt := rt19 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "NonCallableMock" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g18) (rt21) = .ok none (rt21)) →
    (isFunction (g18) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g18) (withSelf (.null) [g20, arg0]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call22) "__delattr__" (rt23) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [arg1]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt28 → loadGlobal e "_missing" r = .ok g29 { r with rt := rt30 }) →
    (((((if pyIs (rt30) (call12) (g29) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt30 → loadGlobal e "_deleted" r = .ok g31 { r with rt := rt32 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt32) = .ok a34 rt33) →
    (∀ ctx, om.setItem ctx (a34) (arg1) (g31) (rt33) = .ok () rt35) →
    ∀ fuel : Nat, evalFrame P om (fuel + 38) f none rt = .ok (.none) { rt35 with pyRecursionRemaining := (rt35).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt14 rt17 rt19 rt21 rt23 rt25 : Rt) (arg1 g1 arg0 a6 m8 self9 g10 call12 a15 g18 g20 call22 ev24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_missing" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (m8) (rt11) = .ok none (rt11)) →
    (isFunction (m8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.contains ctx (a15) (arg1) (rt14) = .ok false rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_deleted" r = .ok g18 { r with rt := rt19 }) →
    (((((if pyIs (rt19) (call12) (g18) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "AttributeError" r = .ok g20 { r with rt := rt21 }) →
    (methodParts (g20) (rt21) = .ok none (rt21)) →
    (isFunction (g20) (rt21) = .ok false (rt21)) →
    (∀ ctx, om.call ctx (g20) (withSelf (.null) [arg1]) [] (rt21) = .ok call22 rt23) →
    (rt23.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call22) (Val.null) (rt23) = .error (.exc ev24) rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .error (.exc (ev24)) (excFinalRt P { f with instrPtr := 178 } (ev24) (rt25))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt19 rt21 rt22 rt25 rt27 rt29 rt31 rt32 rt36 rt38 rt39 rt41 rt43 rt44 rt46 : Rt) (arg1 g1 g5 arg0 call7 a10 a14 m16 self17 g18 call20 a23 g26 g28 call30 m33 self34 call35 g37 a40 g42 a45 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "get" (rt13) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_missing" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.contains ctx (a23) (arg1) (rt22) = .ok true rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "_safe_super" r = .ok g26 { r with rt := rt27 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "NonCallableMock" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g26) (rt29) = .ok none (rt29)) →
    (isFunction (g26) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [g28, arg0]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call30) "__delattr__" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [arg1]) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_missing" r = .ok g37 { r with rt := rt38 }) →
    (((((if pyIs (rt38) (call20) (g37) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt38) = .ok a40 rt39) →
    (∀ ctx, om.delItem ctx (a40) (arg1) (rt39) = .ok () rt41) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt41 → loadGlobal e "_deleted" r = .ok g42 { r with rt := rt43 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt43) = .ok a45 rt44) →
    (∀ ctx, om.setItem ctx (a45) (arg1) (g42) (rt44) = .ok () rt46) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt19 rt21 rt22 rt25 rt27 rt29 rt31 rt32 rt36 rt38 rt40 rt41 rt43 : Rt) (arg1 g1 g5 arg0 call7 a10 a14 m16 self17 g18 call20 a23 g26 g28 call30 m33 self34 call35 g37 g39 a42 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "get" (rt13) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_missing" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.contains ctx (a23) (arg1) (rt22) = .ok true rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "_safe_super" r = .ok g26 { r with rt := rt27 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "NonCallableMock" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g26) (rt29) = .ok none (rt29)) →
    (isFunction (g26) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [g28, arg0]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call30) "__delattr__" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) [arg1]) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "_missing" r = .ok g37 { r with rt := rt38 }) →
    (((((if pyIs (rt38) (call20) (g37) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt38 → loadGlobal e "_deleted" r = .ok g39 { r with rt := rt40 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt40) = .ok a42 rt41) →
    (∀ ctx, om.setItem ctx (a42) (arg1) (g39) (rt41) = .ok () rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt19 rt21 rt22 rt25 rt27 rt29 rt31 rt33 : Rt) (arg1 g1 g5 arg0 call7 a10 a14 m16 self17 g18 call20 a23 g26 g28 call30 ev32 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "get" (rt13) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_missing" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.contains ctx (a23) (arg1) (rt22) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "_deleted" r = .ok g26 { r with rt := rt27 }) →
    (((((if pyIs (rt27) (call20) (g26) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "AttributeError" r = .ok g28 { r with rt := rt29 }) →
    (methodParts (g28) (rt29) = .ok none (rt29)) →
    (isFunction (g28) (rt29) = .ok false (rt29)) →
    (∀ ctx, om.call ctx (g28) (withSelf (.null) [arg1]) [] (rt29) = .ok call30 rt31) →
    (rt31.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call30) (Val.null) (rt31) = .error (.exc ev32) rt33) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .error (.exc (ev32)) (excFinalRt P { f with instrPtr := 178 } (ev32) (rt33))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt14 rt17 rt19 rt21 rt22 rt24 rt26 rt27 rt29 : Rt) (arg1 g1 arg0 a6 m8 self9 g10 call12 a15 g18 g20 a23 g25 a28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_missing" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (m8) (rt11) = .ok none (rt11)) →
    (isFunction (m8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.contains ctx (a15) (arg1) (rt14) = .ok false rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_deleted" r = .ok g18 { r with rt := rt19 }) →
    (((((if pyIs (rt19) (call12) (g18) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "_missing" r = .ok g20 { r with rt := rt21 }) →
    (((((if pyIs (rt21) (call12) (g20) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.delItem ctx (a23) (arg1) (rt22) = .ok () rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "_deleted" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt26) = .ok a28 rt27) →
    (∀ ctx, om.setItem ctx (a28) (arg1) (g25) (rt27) = .ok () rt29) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .ok (.none) { rt29 with pyRecursionRemaining := (rt29).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt7 rt11 rt13 rt14 rt17 rt19 rt21 rt23 rt24 rt26 : Rt) (arg1 g1 arg0 a6 m8 self9 g10 call12 a15 g18 g20 g22 a25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok false rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getMethod ctx (a6) "get" (rt5) = .ok (m8, self9) rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_missing" r = .ok g10 { r with rt := rt11 }) →
    (methodParts (m8) (rt11) = .ok none (rt11)) →
    (isFunction (m8) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m8) (withSelf (self9) [arg1, g10]) [] (rt11) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.contains ctx (a15) (arg1) (rt14) = .ok false rt17) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt17 → loadGlobal e "_deleted" r = .ok g18 { r with rt := rt19 }) →
    (((((if pyIs (rt19) (call12) (g18) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "_missing" r = .ok g20 { r with rt := rt21 }) →
    (((((if pyIs (rt21) (call12) (g20) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "_deleted" r = .ok g22 { r with rt := rt23 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.setItem ctx (a25) (arg1) (g22) (rt24) = .ok () rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt21 rt24 rt25 rt27 rt31 rt33 rt34 rt37 rt39 rt41 rt43 rt44 rt48 rt50 rt51 rt53 rt55 rt56 rt58 : Rt) (arg1 g1 g5 arg0 call7 a10 g13 g15 call17 call19 a22 a26 m28 self29 g30 call32 a35 g38 g40 call42 m45 self46 call47 g49 a52 g54 a57 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "delattr" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call17, arg1]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.contains ctx (a22) (arg1) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "get" (rt25) = .ok (m28, self29) rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "_missing" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (m28) (rt31) = .ok none (rt31)) →
    (isFunction (m28) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [arg1, g30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.contains ctx (a35) (arg1) (rt34) = .ok true rt37) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt37 → loadGlobal e "_safe_super" r = .ok g38 { r with rt := rt39 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "NonCallableMock" r = .ok g40 { r with rt := rt41 }) →
    (methodParts (g38) (rt41) = .ok none (rt41)) →
    (isFunction (g38) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (g38) (withSelf (.null) [g40, arg0]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call42) "__delattr__" (rt43) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) [arg1]) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "_missing" r = .ok g49 { r with rt := rt50 }) →
    (((((if pyIs (rt50) (call32) (g49) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt50) = .ok a52 rt51) →
    (∀ ctx, om.delItem ctx (a52) (arg1) (rt51) = .ok () rt53) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt53 → loadGlobal e "_deleted" r = .ok g54 { r with rt := rt55 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt55) = .ok a57 rt56) →
    (∀ ctx, om.setItem ctx (a57) (arg1) (g54) (rt56) = .ok () rt58) →
    ∀ fuel : Nat, evalFrame P om (fuel + 63) f none rt = .ok (.none) { rt58 with pyRecursionRemaining := (rt58).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt21 rt24 rt25 rt27 rt31 rt33 rt34 rt37 rt39 rt41 rt43 rt44 rt48 rt50 rt52 rt53 rt55 : Rt) (arg1 g1 g5 arg0 call7 a10 g13 g15 call17 call19 a22 a26 m28 self29 g30 call32 a35 g38 g40 call42 m45 self46 call47 g49 g51 a54 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "delattr" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call17, arg1]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.contains ctx (a22) (arg1) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "get" (rt25) = .ok (m28, self29) rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "_missing" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (m28) (rt31) = .ok none (rt31)) →
    (isFunction (m28) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [arg1, g30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.contains ctx (a35) (arg1) (rt34) = .ok true rt37) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt37 → loadGlobal e "_safe_super" r = .ok g38 { r with rt := rt39 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "NonCallableMock" r = .ok g40 { r with rt := rt41 }) →
    (methodParts (g38) (rt41) = .ok none (rt41)) →
    (isFunction (g38) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (g38) (withSelf (.null) [g40, arg0]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call42) "__delattr__" (rt43) = .ok (m45, self46) rt44) →
    (methodParts (m45) (rt44) = .ok none (rt44)) →
    (isFunction (m45) (rt44) = .ok false (rt44)) →
    (∀ ctx, om.call ctx (m45) (withSelf (self46) [arg1]) [] (rt44) = .ok call47 rt48) →
    (rt48.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt48 → loadGlobal e "_missing" r = .ok g49 { r with rt := rt50 }) →
    (((((if pyIs (rt50) (call32) (g49) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt50 → loadGlobal e "_deleted" r = .ok g51 { r with rt := rt52 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt52) = .ok a54 rt53) →
    (∀ ctx, om.setItem ctx (a54) (arg1) (g51) (rt53) = .ok () rt55) →
    ∀ fuel : Nat, evalFrame P om (fuel + 58) f none rt = .ok (.none) { rt55 with pyRecursionRemaining := (rt55).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt14 rt16 rt18 rt20 rt21 rt24 rt25 rt27 rt31 rt33 rt34 rt37 rt39 rt41 rt43 rt45 : Rt) (arg1 g1 g5 arg0 call7 a10 g13 g15 call17 call19 a22 a26 m28 self29 g30 call32 a35 g38 g40 call42 ev44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "delattr" r = .ok g13 { r with rt := rt14 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "type" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg0]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [call17, arg1]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.contains ctx (a22) (arg1) (rt21) = .ok true rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getMethod ctx (a26) "get" (rt25) = .ok (m28, self29) rt27) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "_missing" r = .ok g30 { r with rt := rt31 }) →
    (methodParts (m28) (rt31) = .ok none (rt31)) →
    (isFunction (m28) (rt31) = .ok false (rt31)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [arg1, g30]) [] (rt31) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.contains ctx (a35) (arg1) (rt34) = .ok false rt37) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt37 → loadGlobal e "_deleted" r = .ok g38 { r with rt := rt39 }) →
    (((((if pyIs (rt39) (call32) (g38) then 1 else 0) ^^^ 0) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt39 → loadGlobal e "AttributeError" r = .ok g40 { r with rt := rt41 }) →
    (methodParts (g40) (rt41) = .ok none (rt41)) →
    (isFunction (g40) (rt41) = .ok false (rt41)) →
    (∀ ctx, om.call ctx (g40) (withSelf (.null) [arg1]) [] (rt41) = .ok call42 rt43) →
    (rt43.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call42) (Val.null) (rt43) = .error (.exc ev44) rt45) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .error (.exc (ev44)) (excFinalRt P { f with instrPtr := 178 } (ev44) (rt45))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt19 rt21 rt22 rt25 rt27 rt29 rt30 rt32 rt34 rt35 rt37 : Rt) (arg1 g1 g5 arg0 call7 a10 a14 m16 self17 g18 call20 a23 g26 g28 a31 g33 a36 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "get" (rt13) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_missing" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.contains ctx (a23) (arg1) (rt22) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "_deleted" r = .ok g26 { r with rt := rt27 }) →
    (((((if pyIs (rt27) (call20) (g26) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "_missing" r = .ok g28 { r with rt := rt29 }) →
    (((((if pyIs (rt29) (call20) (g28) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.delItem ctx (a31) (arg1) (rt30) = .ok () rt32) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt32 → loadGlobal e "_deleted" r = .ok g33 { r with rt := rt34 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt34) = .ok a36 rt35) →
    (∀ ctx, om.setItem ctx (a36) (arg1) (g33) (rt35) = .ok () rt37) →
    ∀ fuel : Nat, evalFrame P om (fuel + 45) f none rt = .ok (.none) { rt37 with pyRecursionRemaining := (rt37).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt9 rt12 rt13 rt15 rt19 rt21 rt22 rt25 rt27 rt29 rt31 rt32 rt34 : Rt) (arg1 g1 g5 arg0 call7 a10 a14 m16 self17 g18 call20 a23 g26 g28 g30 a33 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py_NonCallableMock___delattr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "_all_magics" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.contains ctx (g1) (arg1) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call7) "__dict__" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.contains ctx (a10) (arg1) (rt9) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "get" (rt13) = .ok (m16, self17) rt15) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt15 → loadGlobal e "_missing" r = .ok g18 { r with rt := rt19 }) →
    (methodParts (m16) (rt19) = .ok none (rt19)) →
    (isFunction (m16) (rt19) = .ok false (rt19)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, g18]) [] (rt19) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "__dict__" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.contains ctx (a23) (arg1) (rt22) = .ok false rt25) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "_deleted" r = .ok g26 { r with rt := rt27 }) →
    (((((if pyIs (rt27) (call20) (g26) then 1 else 0) ^^^ 0) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt27 → loadGlobal e "_missing" r = .ok g28 { r with rt := rt29 }) →
    (((((if pyIs (rt29) (call20) (g28) then 1 else 0) ^^^ 1) != 0)) = false) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt29 → loadGlobal e "_deleted" r = .ok g30 { r with rt := rt31 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mock_children" (rt31) = .ok a33 rt32) →
    (∀ ctx, om.setItem ctx (a33) (arg1) (g30) (rt32) = .ok () rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 40) f none rt = .ok (.none) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py_NonCallableMock___delattr___wp : w17at_Lib_unittest_mock_py_NonCallableMock___delattr___spec := by
  unfold w17at_Lib_unittest_mock_py_NonCallableMock___delattr___spec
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


def w17at_Lib_unittest_mock_py__AnyComparer___contains___code : Code :=
{
  name := "__contains__"
  qualname := "_AnyComparer.__contains__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 11
  consts := #[.bool true]
  names := #["len", "all", "zip"]
  localsplusnames := #["self", "item", "_call", "expected", "actual"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 83 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 3 }, { op := .LOAD_FAST_AND_CLEAR, arg := 4 }, { op := .SWAP, arg := 3 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 52 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .STORE_FAST, arg := 4 }, { op := .STORE_FAST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 81 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .RETURN_VALUE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 3 }, { op := .STORE_FAST, arg := 4 }, { op := .STORE_FAST, arg := 3 }, { op := .RERAISE, arg := 0 }]
  exceptiontable := #[181, 17, 65, 30, 14]
}

def w17at_Lib_unittest_mock_py__AnyComparer___contains___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__AnyComparer___contains___code) →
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
    P[f.code]? = some (w17at_Lib_unittest_mock_py__AnyComparer___contains___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e c, (getIterStack e c (arg0) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__AnyComparer___contains___wp : w17at_Lib_unittest_mock_py__AnyComparer___contains___spec := by
  unfold w17at_Lib_unittest_mock_py__AnyComparer___contains___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py__check_spec_arg_typos_code (k_2 : Val) : Code :=
{
  name := "_check_spec_arg_typos"
  qualname := "_check_spec_arg_typos"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "autospect", .str " might be a typo; use unsafe=True if this is intended", k_2]
  names := #["RuntimeError"]
  localsplusnames := #["kwargs_to_check", "typos", "typo"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST, arg := 1 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_mock_py__check_spec_arg_typos_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (k_2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__check_spec_arg_typos_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (k_2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt4 : Rt) (k_2 it1 idx2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__check_spec_arg_typos_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (k_2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok none rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt10 rt12 rt14 rt16 : Rt) (k_2 it1 idx2 item4 idx5 arg0 g9 call13 ev15 : Val) (cv11 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__check_spec_arg_typos_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (k_2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (2 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg0) (item4) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "RuntimeError" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.repr ctx (item4) (rt10) = .ok (.str cv11) rt12) →
    (methodParts (g9) (rt12) = .ok none (rt12)) →
    (isFunction (g9) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str (String.join (([Val.str cv11, Val.str " might be a typo; use unsafe=True if this is intended"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call13) (Val.null) (rt14) = .error (.exc ev15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .error (.exc (ev15)) (excFinalRt P { f with instrPtr := 32 } (ev15) (rt16))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt3 rt6 rt8 rt9 : Rt) (k_2 it1 idx2 item4 idx5 arg0 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__check_spec_arg_typos_code k_2) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ e c, (getIterStack e c (k_2) : RM (List Val)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok [it1, idx2] rt3) →
    (∀ e, (virtualNext e (it1) (idx2) : RM (Option (Val × Val))) (rt3) = .ok (some (item4, idx5)) rt6) →
    (2 < f.fast.size) →
    (∀ ctx, om.contains ctx (arg0) (item4) (rt6) = .ok false rt8) →
    ((rt8).pendingExc = .null) →
    (∀ e, (virtualNext e (it1) (idx5) : RM (Option (Val × Val))) (rt8) = .ok none rt9) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt9 with pyRecursionRemaining := (rt9).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__check_spec_arg_typos_wp : w17at_Lib_unittest_mock_py__check_spec_arg_typos_spec := by
  unfold w17at_Lib_unittest_mock_py__check_spec_arg_typos_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py__patch___init___code : Code :=
{
  name := "__init__"
  qualname := "_patch.__init__"
  flags := 134217731
  argcount := 10
  posonlyargcount := 0
  kwonlyargcount := 1
  nlocalsplus := 11
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.none, .str "Cannot use 'new' and 'new_callable' together", .str "Cannot use 'autospec' and 'new_callable' together", .str "Cannot spec attr ", .str " as the spec has already been mocked out. [spec=", .str "]", .str " as the spec_set target has already been mocked out. [spec_set="]
  names := #["DEFAULT", "ValueError", "_check_spec_arg_typos", "_is_instance_mock", "InvalidSpecError", "getter", "attribute", "new", "new_callable", "spec", "create", "has_local", "spec_set", "autospec", "kwargs", "additional_patchers", "is_started"]
  localsplusnames := #["self", "getter", "attribute", "new", "spec", "create", "spec_set", "autospec", "new_callable", "kwargs", "unsafe"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .POP_JUMP_IF_NONE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 1 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .POP_JUMP_IF_NONE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 10 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .BUILD_STRING, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 5 }, { op := .BUILD_STRING, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 128 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 96 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 112 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 144 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_mock_py__patch___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg8 arg10 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[8]? = some arg8 →
    f.fast[10]? = some arg10 →
    (arg8 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 43 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg8 arg3 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[3]? = some arg3 →
    f.fast[8]? = some arg8 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 7 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (arg8 arg3 g1 g3 call5 ev7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[3]? = some arg3 →
    f.fast[8]? = some arg8 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = true) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [.str "Cannot use 'new' and 'new_callable' together"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call5) (Val.null) (rt6) = .error (.exc ev7) rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 26 } (ev7) (rt8))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 : Rt) (arg8 arg10 g3 arg4 call5 g9 arg2 call15 ev17 : Val) (cv11 cv13 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    f.fast[8]? = some arg8 →
    f.fast[10]? = some arg10 →
    (arg8 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_is_instance_mock" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg4]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "InvalidSpecError" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.repr ctx (arg2) (rt10) = .ok (.str cv11) rt12) →
    (∀ ctx, om.repr ctx (arg4) (rt12) = .ok (.str cv13) rt14) →
    (methodParts (g9) (rt14) = .ok none (rt14)) →
    (isFunction (g9) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv11, Val.str " as the spec has already been mocked out. [spec=", Val.str cv13, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call15) (Val.null) (rt16) = .error (.exc ev17) rt18) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .error (.exc (ev17)) (excFinalRt P { f with instrPtr := 97 } (ev17) (rt18))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 : Rt) (arg8 arg10 g3 arg9 call5 g7 arg4 call9 g13 arg2 call19 ev21 : Val) (cv15 cv17 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_check_spec_arg_typos" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg9]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "_is_instance_mock" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg4]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok true rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "InvalidSpecError" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.repr ctx (arg2) (rt14) = .ok (.str cv15) rt16) →
    (∀ ctx, om.repr ctx (arg4) (rt16) = .ok (.str cv17) rt18) →
    (methodParts (g13) (rt18) = .ok none (rt18)) →
    (isFunction (g13) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv15, Val.str " as the spec has already been mocked out. [spec=", Val.str cv17, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call19) (Val.null) (rt20) = .error (.exc ev21) rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .error (.exc (ev21)) (excFinalRt P { f with instrPtr := 97 } (ev21) (rt22))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 : Rt) (arg8 arg3 g1 arg7 g3 call5 ev7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[3]? = some arg3 →
    f.fast[7]? = some arg7 →
    f.fast[8]? = some arg8 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (arg7 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "ValueError" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [.str "Cannot use 'autospec' and 'new_callable' together"]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call5) (Val.null) (rt6) = .error (.exc ev7) rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .error (.exc (ev7)) (excFinalRt P { f with instrPtr := 41 } (ev7) (rt8))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 : Rt) (arg8 arg10 g3 arg4 call5 g9 arg6 call11 g15 arg2 call21 ev23 : Val) (cv17 cv19 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    f.fast[6]? = some arg6 →
    f.fast[8]? = some arg8 →
    f.fast[10]? = some arg10 →
    (arg8 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_is_instance_mock" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg4]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_is_instance_mock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg6]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "InvalidSpecError" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.repr ctx (arg2) (rt16) = .ok (.str cv17) rt18) →
    (∀ ctx, om.repr ctx (arg6) (rt18) = .ok (.str cv19) rt20) →
    (methodParts (g15) (rt20) = .ok none (rt20)) →
    (isFunction (g15) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv17, Val.str " as the spec_set target has already been mocked out. [spec_set=", Val.str cv19, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call21) (Val.null) (rt22) = .error (.exc ev23) rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .error (.exc (ev23)) (excFinalRt P { f with instrPtr := 134 } (ev23) (rt24))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt15 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt23 rt24 rt25 rt26 : Rt) (arg8 arg10 g3 arg4 call5 g9 arg6 call11 arg1 arg0 arg2 arg3 arg5 arg7 arg9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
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
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_is_instance_mock" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg4]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_is_instance_mock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg6]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ ctx, om.setAttr ctx (arg0) "getter" (arg1) (rt14) = .ok () rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "attribute" (arg2) (rt15) = .ok () rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "new" (arg3) (rt16) = .ok () rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "new_callable" (arg8) (rt17) = .ok () rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "spec" (arg4) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "create" (arg5) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "has_local" (.bool false) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "spec_set" (arg6) (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "autospec" (arg7) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (arg9) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "additional_patchers" (.ref (rt24).heap.size) ({ rt24 with heap := (rt24).heap.push (.list ([] : List Val).toArray) }) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "is_started" (.bool false) (rt25) = .ok () rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 46) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 : Rt) (arg8 arg10 g3 arg9 call5 g7 arg4 call9 g13 arg6 call15 g19 arg2 call25 ev27 : Val) (cv21 cv23 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[4]? = some arg4 →
    f.fast[6]? = some arg6 →
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_check_spec_arg_typos" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg9]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "_is_instance_mock" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg4]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_is_instance_mock" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg6]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok true rt18) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "InvalidSpecError" r = .ok g19 { r with rt := rt20 }) →
    (∀ ctx, om.repr ctx (arg2) (rt20) = .ok (.str cv21) rt22) →
    (∀ ctx, om.repr ctx (arg6) (rt22) = .ok (.str cv23) rt24) →
    (methodParts (g19) (rt24) = .ok none (rt24)) →
    (isFunction (g19) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv21, Val.str " as the spec_set target has already been mocked out. [spec_set=", Val.str cv23, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call25) (Val.null) (rt26) = .error (.exc ev27) rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 35) f none rt = .error (.exc (ev27)) (excFinalRt P { f with instrPtr := 134 } (ev27) (rt28))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt19 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt27 rt28 rt29 rt30 : Rt) (arg8 arg10 g3 arg9 call5 g7 arg4 call9 g13 arg6 call15 arg1 arg0 arg2 arg3 arg5 arg7 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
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
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "_check_spec_arg_typos" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg9]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "_is_instance_mock" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg4]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok false rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_is_instance_mock" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg6]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call15) (rt16) = .ok false rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "getter" (arg1) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "attribute" (arg2) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "new" (arg3) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "new_callable" (arg8) (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "spec" (arg4) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "create" (arg5) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "has_local" (.bool false) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "spec_set" (arg6) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "autospec" (arg7) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (arg9) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "additional_patchers" (.ref (rt28).heap.size) ({ rt28 with heap := (rt28).heap.push (.list ([] : List Val).toArray) }) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "is_started" (.bool false) (rt29) = .ok () rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 51) f none rt = .ok (.none) { rt30 with pyRecursionRemaining := (rt30).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (arg8 arg3 g1 arg7 arg10 g5 arg4 call7 g11 arg2 call17 ev19 : Val) (cv13 cv15 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[7]? = some arg7 →
    f.fast[8]? = some arg8 →
    f.fast[10]? = some arg10 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (arg7 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_is_instance_mock" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg4]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok true rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "InvalidSpecError" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.repr ctx (arg2) (rt12) = .ok (.str cv13) rt14) →
    (∀ ctx, om.repr ctx (arg4) (rt14) = .ok (.str cv15) rt16) →
    (methodParts (g11) (rt16) = .ok none (rt16)) →
    (isFunction (g11) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv13, Val.str " as the spec has already been mocked out. [spec=", Val.str cv15, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call17) (Val.null) (rt18) = .error (.exc ev19) rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .error (.exc (ev19)) (excFinalRt P { f with instrPtr := 97 } (ev19) (rt20))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 : Rt) (arg8 arg3 g1 arg7 arg10 g5 arg9 call7 g9 arg4 call11 g15 arg2 call21 ev23 : Val) (cv17 cv19 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[7]? = some arg7 →
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (arg7 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_check_spec_arg_typos" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg9]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_is_instance_mock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg4]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "InvalidSpecError" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.repr ctx (arg2) (rt16) = .ok (.str cv17) rt18) →
    (∀ ctx, om.repr ctx (arg4) (rt18) = .ok (.str cv19) rt20) →
    (methodParts (g15) (rt20) = .ok none (rt20)) →
    (isFunction (g15) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv17, Val.str " as the spec has already been mocked out. [spec=", Val.str cv19, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call21) (Val.null) (rt22) = .error (.exc ev23) rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .error (.exc (ev23)) (excFinalRt P { f with instrPtr := 97 } (ev23) (rt24))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 : Rt) (arg8 arg3 g1 arg7 arg10 g5 arg4 call7 g11 arg6 call13 g17 arg2 call23 ev25 : Val) (cv19 cv21 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[6]? = some arg6 →
    f.fast[7]? = some arg7 →
    f.fast[8]? = some arg8 →
    f.fast[10]? = some arg10 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (arg7 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_is_instance_mock" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg4]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_is_instance_mock" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg6]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok true rt16) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "InvalidSpecError" r = .ok g17 { r with rt := rt18 }) →
    (∀ ctx, om.repr ctx (arg2) (rt18) = .ok (.str cv19) rt20) →
    (∀ ctx, om.repr ctx (arg6) (rt20) = .ok (.str cv21) rt22) →
    (methodParts (g17) (rt22) = .ok none (rt22)) →
    (isFunction (g17) (rt22) = .ok false (rt22)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv19, Val.str " as the spec_set target has already been mocked out. [spec_set=", Val.str cv21, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt22) = .ok call23 rt24) →
    (rt24.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call23) (Val.null) (rt24) = .error (.exc ev25) rt26) →
    ∀ fuel : Nat, evalFrame P om (fuel + 37) f none rt = .error (.exc (ev25)) (excFinalRt P { f with instrPtr := 134 } (ev25) (rt26))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt17 rt18 rt19 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt27 rt28 : Rt) (arg8 arg3 g1 arg7 arg10 g5 arg4 call7 g11 arg6 call13 arg1 arg0 arg2 arg5 arg9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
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
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (arg7 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) (rt2) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_is_instance_mock" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg4]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call7) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "_is_instance_mock" r = .ok g11 { r with rt := rt12 }) →
    (methodParts (g11) (rt12) = .ok none (rt12)) →
    (isFunction (g11) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g11) (withSelf (.null) [arg6]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call13) (rt14) = .ok false rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "getter" (arg1) (rt16) = .ok () rt17) →
    (∀ ctx, om.setAttr ctx (arg0) "attribute" (arg2) (rt17) = .ok () rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "new" (arg3) (rt18) = .ok () rt19) →
    (∀ ctx, om.setAttr ctx (arg0) "new_callable" (arg8) (rt19) = .ok () rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "spec" (arg4) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "create" (arg5) (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "has_local" (.bool false) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "spec_set" (arg6) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "autospec" (arg7) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (arg9) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "additional_patchers" (.ref (rt26).heap.size) ({ rt26 with heap := (rt26).heap.push (.list ([] : List Val).toArray) }) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "is_started" (.bool false) (rt27) = .ok () rt28) →
    ∀ fuel : Nat, evalFrame P om (fuel + 53) f none rt = .ok (.none) { rt28 with pyRecursionRemaining := (rt28).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt22 rt24 rt26 rt28 rt30 : Rt) (arg8 arg3 g1 arg7 arg10 g5 arg9 call7 g9 arg4 call11 g15 arg6 call17 g21 arg2 call27 ev29 : Val) (cv23 cv25 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[6]? = some arg6 →
    f.fast[7]? = some arg7 →
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (arg7 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_check_spec_arg_typos" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg9]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_is_instance_mock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg4]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_is_instance_mock" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg6]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok true rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "InvalidSpecError" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.repr ctx (arg2) (rt22) = .ok (.str cv23) rt24) →
    (∀ ctx, om.repr ctx (arg6) (rt24) = .ok (.str cv25) rt26) →
    (methodParts (g21) (rt26) = .ok none (rt26)) →
    (isFunction (g21) (rt26) = .ok false (rt26)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [.str (String.join (([Val.str "Cannot spec attr ", Val.str cv23, Val.str " as the spec_set target has already been mocked out. [spec_set=", Val.str cv25, Val.str "]"] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt26) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call27) (Val.null) (rt28) = .error (.exc ev29) rt30) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .error (.exc (ev29)) (excFinalRt P { f with instrPtr := 134 } (ev29) (rt30))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 rt21 rt22 rt23 rt24 rt25 rt26 rt27 rt28 rt29 rt30 rt31 rt32 : Rt) (arg8 arg3 g1 arg7 arg10 g5 arg9 call7 g9 arg4 call11 g15 arg6 call17 arg1 arg0 arg2 arg5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch___init___code) →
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
    f.fast[8]? = some arg8 →
    f.fast[9]? = some arg9 →
    f.fast[10]? = some arg10 →
    (arg8 ≠ .none) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "DEFAULT" r = .ok g1 { r with rt := rt2 }) →
    (((((if pyIs (rt2) (arg3) (g1) then 1 else 0) ^^^ 1) != 0)) = false) →
    (arg7 = .none) →
    (∀ ctx, om.isTrue ctx (arg10) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "_check_spec_arg_typos" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg9]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "_is_instance_mock" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg4]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call11) (rt12) = .ok false rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "_is_instance_mock" r = .ok g15 { r with rt := rt16 }) →
    (methodParts (g15) (rt16) = .ok none (rt16)) →
    (isFunction (g15) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [arg6]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call17) (rt18) = .ok false rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "getter" (arg1) (rt20) = .ok () rt21) →
    (∀ ctx, om.setAttr ctx (arg0) "attribute" (arg2) (rt21) = .ok () rt22) →
    (∀ ctx, om.setAttr ctx (arg0) "new" (arg3) (rt22) = .ok () rt23) →
    (∀ ctx, om.setAttr ctx (arg0) "new_callable" (arg8) (rt23) = .ok () rt24) →
    (∀ ctx, om.setAttr ctx (arg0) "spec" (arg4) (rt24) = .ok () rt25) →
    (∀ ctx, om.setAttr ctx (arg0) "create" (arg5) (rt25) = .ok () rt26) →
    (∀ ctx, om.setAttr ctx (arg0) "has_local" (.bool false) (rt26) = .ok () rt27) →
    (∀ ctx, om.setAttr ctx (arg0) "spec_set" (arg6) (rt27) = .ok () rt28) →
    (∀ ctx, om.setAttr ctx (arg0) "autospec" (arg7) (rt28) = .ok () rt29) →
    (∀ ctx, om.setAttr ctx (arg0) "kwargs" (arg9) (rt29) = .ok () rt30) →
    (∀ ctx, om.setAttr ctx (arg0) "additional_patchers" (.ref (rt30).heap.size) ({ rt30 with heap := (rt30).heap.push (.list ([] : List Val).toArray) }) = .ok () rt31) →
    (∀ ctx, om.setAttr ctx (arg0) "is_started" (.bool false) (rt31) = .ok () rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 58) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__patch___init___wp : w17at_Lib_unittest_mock_py__patch___init___spec := by
  unfold w17at_Lib_unittest_mock_py__patch___init___spec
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
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py__patch_decorate_class_code : Code :=
{
  name := "decorate_class"
  qualname := "_patch.decorate_class"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.str "__call__"]
  names := #["dir", "startswith", "patch", "TEST_PREFIX", "getattr", "hasattr", "copy", "setattr"]
  localsplusnames := #["self", "klass", "attr", "attr_value", "patcher"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 107 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .JUMP_BACKWARD, arg := 73 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 109 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
  exceptiontable := #[]
}

def w17at_Lib_unittest_mock_py__patch_decorate_class_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch_decorate_class_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt8 : Rt) (g1 arg1 call3 it5 idx6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch_decorate_class_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok none rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .ok (arg1) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt10 rt11 rt15 rt16 rt19 rt21 rt22 : Rt) (g1 arg1 call3 it5 idx6 item8 idx9 m12 self13 g14 a17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch_decorate_class_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item8) "startswith" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "patch" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "TEST_PREFIX" (rt15) = .ok a17 rt16) →
    (methodParts (m12) (rt16) = .ok none (rt16)) →
    (isFunction (m12) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [a17]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok false rt21) →
    ((rt21).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt21) = .ok none rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (arg1) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt10 rt11 rt15 rt16 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt32 rt36 rt38 rt40 rt42 rt43 : Rt) (g1 arg1 call3 it5 idx6 item8 idx9 m12 self13 g14 a17 call18 g22 call24 g26 call28 arg0 m33 self34 call35 g37 call39 call41 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch_decorate_class_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item8) "startswith" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "patch" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "TEST_PREFIX" (rt15) = .ok a17 rt16) →
    (methodParts (m12) (rt16) = .ok none (rt16)) →
    (isFunction (m12) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [a17]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok true rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "getattr" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [arg1, item8]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [call24, .str "__call__"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok true rt31) →
    (∀ ctx, om.getMethod ctx (arg0) "copy" (rt31) = .ok (m33, self34) rt32) →
    (methodParts (m33) (rt32) = .ok none (rt32)) →
    (isFunction (m33) (rt32) = .ok false (rt32)) →
    (∀ ctx, om.call ctx (m33) (withSelf (self34) []) [] (rt32) = .ok call35 rt36) →
    (rt36.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt36 → loadGlobal e "setattr" r = .ok g37 { r with rt := rt38 }) →
    (methodParts (call35) (rt38) = .ok none (rt38)) →
    (isFunction (call35) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (call35) (withSelf (.null) [call24]) [] (rt38) = .ok call39 rt40) →
    (rt40.pendingExc = .null) →
    (methodParts (g37) (rt40) = .ok none (rt40)) →
    (isFunction (g37) (rt40) = .ok false (rt40)) →
    (∀ ctx, om.call ctx (g37) (withSelf (.null) [arg1, item8, call39]) [] (rt40) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    ((rt42).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt42) = .ok none rt43) →
    ∀ fuel : Nat, evalFrame P om (fuel + 42) f none rt = .ok (arg1) { rt43 with pyRecursionRemaining := (rt43).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt7 rt10 rt11 rt15 rt16 rt19 rt21 rt23 rt25 rt27 rt29 rt31 rt32 : Rt) (g1 arg1 call3 it5 idx6 item8 idx9 m12 self13 g14 a17 call18 g22 call24 g26 call28 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch_decorate_class_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "dir" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ e c, (getIterStack e c (call3) : RM (List Val)) (rt4) = .ok [it5, idx6] rt7) →
    (∀ e, (virtualNext e (it5) (idx6) : RM (Option (Val × Val))) (rt7) = .ok (some (item8, idx9)) rt10) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (item8) "startswith" (rt10) = .ok (m12, self13) rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "patch" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (g14) "TEST_PREFIX" (rt15) = .ok a17 rt16) →
    (methodParts (m12) (rt16) = .ok none (rt16)) →
    (isFunction (m12) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [a17]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call18) (rt19) = .ok true rt21) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt21 → loadGlobal e "getattr" r = .ok g22 { r with rt := rt23 }) →
    (methodParts (g22) (rt23) = .ok none (rt23)) →
    (isFunction (g22) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g22) (withSelf (.null) [arg1, item8]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt25 → loadGlobal e "hasattr" r = .ok g26 { r with rt := rt27 }) →
    (methodParts (g26) (rt27) = .ok none (rt27)) →
    (isFunction (g26) (rt27) = .ok false (rt27)) →
    (∀ ctx, om.call ctx (g26) (withSelf (.null) [call24, .str "__call__"]) [] (rt27) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call28) (rt29) = .ok false rt31) →
    ((rt31).pendingExc = .null) →
    (∀ e, (virtualNext e (it5) (idx9) : RM (Option (Val × Val))) (rt31) = .ok none rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (arg1) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 })

theorem w17at_Lib_unittest_mock_py__patch_decorate_class_wp : w17at_Lib_unittest_mock_py__patch_decorate_class_spec := by
  unfold w17at_Lib_unittest_mock_py__patch_decorate_class_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w17at_Lib_unittest_mock_py__patch_decoration_helper_code : Code :=
{
  name := "helper"
  qualname := "_patch.decoration_helper"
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

def w17at_Lib_unittest_mock_py__patch_decoration_helper_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt4 : Rt) (cf2 ev3 : Val) (fnobj1 : FuncObj),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch_decoration_helper_code) →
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
    P[f.code]? = some (w17at_Lib_unittest_mock_py__patch_decoration_helper_code) →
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

theorem w17at_Lib_unittest_mock_py__patch_decoration_helper_wp : w17at_Lib_unittest_mock_py__patch_decoration_helper_spec := by
  unfold w17at_Lib_unittest_mock_py__patch_decoration_helper_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w17at-Lib-unittest-case-py--enter-context"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["_enter_context"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 2 paths, sha256=6e1981528bb0e39b)."
    source := "Lib/unittest/case.py:_enter_context"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py__enter_context_spec
    thm := some ``w17at_Lib_unittest_case_py__enter_context_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-expectedFailure"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["expectedFailure"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=23b56bdc580f6a80)."
    source := "Lib/unittest/case.py:expectedFailure"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_expectedFailure_spec
    thm := some ``w17at_Lib_unittest_case_py_expectedFailure_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py--AssertWarnsContext---enter--"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["_AssertWarnsContext.__enter__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 4 paths, sha256=7f78b59f3177b52c)."
    source := "Lib/unittest/case.py:_AssertWarnsContext.__enter__"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py__AssertWarnsContext___enter___spec
    thm := some ``w17at_Lib_unittest_case_py__AssertWarnsContext___enter___wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py--AssertNotWarnsContext---exit--"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["_AssertNotWarnsContext.__exit__"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 5 paths, sha256=adde11337c6beab9)."
    source := "Lib/unittest/case.py:_AssertNotWarnsContext.__exit__"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___spec
    thm := some ``w17at_Lib_unittest_case_py__AssertNotWarnsContext___exit___wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase---init--"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (10/14 non-trivial mutants killed, 2 paths, sha256=198b6ec162dcf822)."
    source := "Lib/unittest/case.py:TestCase.__init__"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase___init___spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase___init___wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase--addExpectedFailure"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase._addExpectedFailure"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=6e6dcf367a101030)."
    source := "Lib/unittest/case.py:TestCase._addExpectedFailure"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase__addExpectedFailure_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase--addDuration"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase._addDuration"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=5ea2073b4a78a10a)."
    source := "Lib/unittest/case.py:TestCase._addDuration"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase__addDuration_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase__addDuration_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase--getAssertEqualityFunc"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase._getAssertEqualityFunc"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 5 paths, sha256=b666282df10c552d)."
    source := "Lib/unittest/case.py:TestCase._getAssertEqualityFunc"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase__getAssertEqualityFunc_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase-assertNotIsInstance"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase.assertNotIsInstance"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 6 paths, sha256=606c3b362f509815)."
    source := "Lib/unittest/case.py:TestCase.assertNotIsInstance"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase_assertNotIsInstance_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase-assertHasAttr"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase.assertHasAttr"]
    statement := "Certified bytecode WP with E37 blind external spec (4/8 non-trivial mutants killed, 5 paths, sha256=37428cd7945a1c72)."
    source := "Lib/unittest/case.py:TestCase.assertHasAttr"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase_assertHasAttr_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase_assertHasAttr_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase-assertNotHasAttr"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase.assertNotHasAttr"]
    statement := "Certified bytecode WP with E37 blind external spec (4/8 non-trivial mutants killed, 5 paths, sha256=25c1c24702cbcd27)."
    source := "Lib/unittest/case.py:TestCase.assertNotHasAttr"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase_assertNotHasAttr_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase-assertRegex"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase.assertRegex"]
    statement := "Certified bytecode WP with E37 blind external spec (5/6 non-trivial mutants killed, 6 paths, sha256=d6b8181c55baa019)."
    source := "Lib/unittest/case.py:TestCase.assertRegex"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase_assertRegex_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase_assertRegex_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-case-py-TestCase--tail-type-check"
    pyFile := "Lib/unittest/case.py"
    pyFns := ["TestCase._tail_type_check"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 13 paths, sha256=a85cfbda88297d39)."
    source := "Lib/unittest/case.py:TestCase._tail_type_check"
    status := .proven
    prop := ``w17at_Lib_unittest_case_py_TestCase__tail_type_check_spec
    thm := some ``w17at_Lib_unittest_case_py_TestCase__tail_type_check_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-loader-py--make-failed-import-test"
    pyFile := "Lib/unittest/loader.py"
    pyFns := ["_make_failed_import_test"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=f97ad81c4ee7263e)."
    source := "Lib/unittest/loader.py:_make_failed_import_test"
    status := .proven
    prop := ``w17at_Lib_unittest_loader_py__make_failed_import_test_spec
    thm := some ``w17at_Lib_unittest_loader_py__make_failed_import_test_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-loader-py-TestLoader-loadTestsFromTestCase"
    pyFile := "Lib/unittest/loader.py"
    pyFns := ["TestLoader.loadTestsFromTestCase"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 7 paths, sha256=9b7535d366b12be4)."
    source := "Lib/unittest/loader.py:TestLoader.loadTestsFromTestCase"
    status := .proven
    prop := ``w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_spec
    thm := some ``w17at_Lib_unittest_loader_py_TestLoader_loadTestsFromTestCase_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-main-py-TestProgram--print-help"
    pyFile := "Lib/unittest/main.py"
    pyFns := ["TestProgram._print_help"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 3 paths, sha256=e4be77d612c99351)."
    source := "Lib/unittest/main.py:TestProgram._print_help"
    status := .proven
    prop := ``w17at_Lib_unittest_main_py_TestProgram__print_help_spec
    thm := some ``w17at_Lib_unittest_main_py_TestProgram__print_help_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-main-py-TestProgram-parseArgs"
    pyFile := "Lib/unittest/main.py"
    pyFns := ["TestProgram.parseArgs"]
    statement := "Certified bytecode WP with E37 blind external spec (10/16 non-trivial mutants killed, 4 paths, sha256=9366e4481c24359a)."
    source := "Lib/unittest/main.py:TestProgram.parseArgs"
    status := .proven
    prop := ``w17at_Lib_unittest_main_py_TestProgram_parseArgs_spec
    thm := some ``w17at_Lib_unittest_main_py_TestProgram_parseArgs_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-main-py-TestProgram--getDiscoveryArgParser"
    pyFile := "Lib/unittest/main.py"
    pyFns := ["TestProgram._getDiscoveryArgParser"]
    statement := "Certified bytecode WP with E37 blind external spec (13/16 non-trivial mutants killed, 3 paths, sha256=39864db201e3434f)."
    source := "Lib/unittest/main.py:TestProgram._getDiscoveryArgParser"
    status := .proven
    prop := ``w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_spec
    thm := some ``w17at_Lib_unittest_main_py_TestProgram__getDiscoveryArgParser_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-main-py-TestProgram--do-discovery"
    pyFile := "Lib/unittest/main.py"
    pyFns := ["TestProgram._do_discovery"]
    statement := "Certified bytecode WP with E37 blind external spec (5/7 non-trivial mutants killed, 4 paths, sha256=1f271c544af37621)."
    source := "Lib/unittest/main.py:TestProgram._do_discovery"
    status := .proven
    prop := ``w17at_Lib_unittest_main_py_TestProgram__do_discovery_spec
    thm := some ``w17at_Lib_unittest_main_py_TestProgram__do_discovery_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-main-py-TestProgram-runTests"
    pyFile := "Lib/unittest/main.py"
    pyFns := ["TestProgram.runTests"]
    statement := "Certified bytecode WP with E37 blind external spec (11/13 non-trivial mutants killed, 12 paths, sha256=0e6f4195bc3a6419)."
    source := "Lib/unittest/main.py:TestProgram.runTests"
    status := .proven
    prop := ``w17at_Lib_unittest_main_py_TestProgram_runTests_spec
    thm := some ``w17at_Lib_unittest_main_py_TestProgram_runTests_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--is-async-obj"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_is_async_obj"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 10 paths, sha256=e769b776527bdb7a)."
    source := "Lib/unittest/mock.py:_is_async_obj"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__is_async_obj_spec
    thm := some ``w17at_Lib_unittest_mock_py__is_async_obj_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--copy-func-details"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_copy_func_details"]
    statement := "Certified bytecode WP with E37 blind external spec (3/6 non-trivial mutants killed, 3 paths, sha256=3c6123508878e327)."
    source := "Lib/unittest/mock.py:_copy_func_details"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__copy_func_details_spec
    thm := some ``w17at_Lib_unittest_mock_py__copy_func_details_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--callable"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_callable"]
    statement := "Certified bytecode WP with E37 blind external spec (8/8 non-trivial mutants killed, 5 paths, sha256=8d47400f5e5cecfc)."
    source := "Lib/unittest/mock.py:_callable"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__callable_spec
    thm := some ``w17at_Lib_unittest_mock_py__callable_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--instance-callable"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_instance_callable"]
    statement := "Certified bytecode WP with E37 blind external spec (9/9 non-trivial mutants killed, 5 paths, sha256=6b8a4c987aaa64ac)."
    source := "Lib/unittest/mock.py:_instance_callable"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__instance_callable_spec
    thm := some ``w17at_Lib_unittest_mock_py__instance_callable_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py-NonCallableMock---delattr--"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["NonCallableMock.__delattr__"]
    statement := "Certified bytecode WP with E37 blind external spec (7/12 non-trivial mutants killed, 15 paths, sha256=e0baae94938048ac)."
    source := "Lib/unittest/mock.py:NonCallableMock.__delattr__"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py_NonCallableMock___delattr___spec
    thm := some ``w17at_Lib_unittest_mock_py_NonCallableMock___delattr___wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--AnyComparer---contains--"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_AnyComparer.__contains__"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 2 paths, sha256=35cf47ea66c4e27e)."
    source := "Lib/unittest/mock.py:_AnyComparer.__contains__"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__AnyComparer___contains___spec
    thm := some ``w17at_Lib_unittest_mock_py__AnyComparer___contains___wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--check-spec-arg-typos"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_check_spec_arg_typos"]
    statement := "Certified bytecode WP with E37 blind external spec (5/7 non-trivial mutants killed, 4 paths, sha256=d99c69f1b7391115)."
    source := "Lib/unittest/mock.py:_check_spec_arg_typos"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__check_spec_arg_typos_spec
    thm := some ``w17at_Lib_unittest_mock_py__check_spec_arg_typos_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--patch---init--"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (11/16 non-trivial mutants killed, 16 paths, sha256=7be31ecee9c9ced3)."
    source := "Lib/unittest/mock.py:_patch.__init__"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__patch___init___spec
    thm := some ``w17at_Lib_unittest_mock_py__patch___init___wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--patch-decorate-class"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch.decorate_class"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 5 paths, sha256=8679b66f034f144e)."
    source := "Lib/unittest/mock.py:_patch.decorate_class"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__patch_decorate_class_spec
    thm := some ``w17at_Lib_unittest_mock_py__patch_decorate_class_wp },
  { id := "bytecode-wp-w17at-Lib-unittest-mock-py--patch-decoration-helper"
    pyFile := "Lib/unittest/mock.py"
    pyFns := ["_patch.decoration_helper"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 2 paths, sha256=79d123485ba00ed7)."
    source := "Lib/unittest/mock.py:_patch.decoration_helper"
    status := .proven
    prop := ``w17at_Lib_unittest_mock_py__patch_decoration_helper_spec
    thm := some ``w17at_Lib_unittest_mock_py__patch_decoration_helper_wp }
]

end PyLean.Bytecode.Wave17at
