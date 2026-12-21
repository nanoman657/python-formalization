import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 14 (Wave14g): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave14g

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w14g_Lib_wsgiref_validate_py_InputWrapper_read_code : Code :=
{
  name := "read"
  qualname := "InputWrapper.read"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1)]
  names := #["assert_", "len", "input", "read", "type", "bytes"]
  localsplusnames := #["self", "args", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_InputWrapper_read_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_InputWrapper_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt18 rt20 rt22 rt24 rt26 : Rt) (g1 g3 arg1 call5 cmp7 call9 arg0 a12 a14 callex15 g17 g19 call21 g23 call25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_InputWrapper_read_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "len" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 72 (call5) (Val.int 1) (rt6) = .ok cmp7 rt8) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [cmp7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "input" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "read" (rt11) = .ok a14 rt13) →
    ((isExactTuple (arg1) : RM Bool) (rt13) = .ok true (rt13)) →
    ((isFunction (a14) : RM Bool) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.callDict ctx (a14) (arg1) (.null) (rt13) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "assert_" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [callex15]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "bytes" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g17) (rt24) = .ok none (rt24)) →
    (isFunction (g17) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [.bool (((if pyIs (rt24) (call21) (g23) then 1 else 0) ^^^ 0) != 0)]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (callex15) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_InputWrapper_read_wp : w14g_Lib_wsgiref_validate_py_InputWrapper_read_spec := by
  unfold w14g_Lib_wsgiref_validate_py_InputWrapper_read_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_InputWrapper_readline_code : Code :=
{
  name := "readline"
  qualname := "InputWrapper.readline"
  flags := 134217735
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1)]
  names := #["assert_", "len", "input", "readline", "type", "bytes"]
  localsplusnames := #["self", "args", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .COMPARE_OP, arg := 42 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL_FUNCTION_EX, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_InputWrapper_readline_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_InputWrapper_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt16 rt18 rt20 rt22 rt24 rt26 : Rt) (g1 g3 arg1 call5 cmp7 call9 arg0 a12 a14 callex15 g17 g19 call21 g23 call25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_InputWrapper_readline_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "len" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, evalCompareOp om ctx 42 (call5) (Val.int 1) (rt6) = .ok cmp7 rt8) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [cmp7]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "input" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "readline" (rt11) = .ok a14 rt13) →
    ((isExactTuple (arg1) : RM Bool) (rt13) = .ok true (rt13)) →
    ((isFunction (a14) : RM Bool) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.callDict ctx (a14) (arg1) (.null) (rt13) = .ok callex15 rt16) →
    (rt16.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt16 → loadGlobal e "assert_" r = .ok g17 { r with rt := rt18 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt18 → loadGlobal e "type" r = .ok g19 { r with rt := rt20 }) →
    (methodParts (g19) (rt20) = .ok none (rt20)) →
    (isFunction (g19) (rt20) = .ok false (rt20)) →
    (∀ ctx, om.call ctx (g19) (withSelf (.null) [callex15]) [] (rt20) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt22 → loadGlobal e "bytes" r = .ok g23 { r with rt := rt24 }) →
    (methodParts (g17) (rt24) = .ok none (rt24)) →
    (isFunction (g17) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (g17) (withSelf (.null) [.bool (((if pyIs (rt24) (call21) (g23) then 1 else 0) ^^^ 0) != 0)]) [] (rt24) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 28) f none rt = .ok (callex15) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_InputWrapper_readline_wp : w14g_Lib_wsgiref_validate_py_InputWrapper_readline_spec := by
  unfold w14g_Lib_wsgiref_validate_py_InputWrapper_readline_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_InputWrapper_close_code : Code :=
{
  name := "close"
  qualname := "InputWrapper.close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0), .str "input.close() must not be called"]
  names := #["assert_"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_InputWrapper_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_InputWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_InputWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [Val.int 0, .str "input.close() must not be called"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_InputWrapper_close_wp : w14g_Lib_wsgiref_validate_py_InputWrapper_close_spec := by
  unfold w14g_Lib_wsgiref_validate_py_InputWrapper_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_code : Code :=
{
  name := "write"
  qualname := "ErrorWrapper.write"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["assert_", "type", "str", "errors", "write"]
  localsplusnames := #["self", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt13 rt17 : Rt) (g1 g3 arg1 call5 g7 call9 arg0 a12 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "str" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.bool (((if pyIs (rt8) (call5) (g7) then 1 else 0) ^^^ 0) != 0)]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "errors" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getMethod ctx (a12) "write" (rt11) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [arg1]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_wp : w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_spec := by
  unfold w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_code : Code :=
{
  name := "close"
  qualname := "ErrorWrapper.close"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0), .str "errors.close() must not be called"]
  names := #["assert_"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 call3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [Val.int 0, .str "errors.close() must not be called"]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_wp : w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_spec := by
  unfold w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_WriteWrapper___call___code : Code :=
{
  name := "__call__"
  qualname := "WriteWrapper.__call__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["assert_", "type", "bytes", "writer"]
  localsplusnames := #["self", "s"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_WriteWrapper___call___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_WriteWrapper___call___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt11 rt15 : Rt) (g1 g3 arg1 call5 g7 call9 arg0 m12 self13 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_WriteWrapper___call___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "type" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g3) (rt4) = .ok none (rt4)) →
    (isFunction (g3) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg1]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "bytes" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g1) (rt8) = .ok none (rt8)) →
    (isFunction (g1) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.bool (((if pyIs (rt8) (call5) (g7) then 1 else 0) ^^^ 0) != 0)]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "writer" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_WriteWrapper___call___wp : w14g_Lib_wsgiref_validate_py_WriteWrapper___call___spec := by
  unfold w14g_Lib_wsgiref_validate_py_WriteWrapper___call___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___code : Code :=
{
  name := "__del__"
  qualname := "IteratorWrapper.__del__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Iterator garbage collected without being closed"]
  names := #["closed", "sys", "stderr", "write", "assert_"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "closed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt10 : Rt) (arg0 a2 g5 a8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "closed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "assert_" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "closed" (rt6) = .ok a8 rt7) →
    (methodParts (g5) (rt7) = .ok none (rt7)) →
    (isFunction (g5) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [a8, .str "Iterator garbage collected without being closed"]) [] (rt7) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 14) f none rt = .ok (.none) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt9 rt13 rt15 rt16 rt19 : Rt) (arg0 a2 g5 a8 m10 self11 call12 g14 a17 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "closed" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "sys" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (g5) "stderr" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (a8) "write" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) [.str "Iterator garbage collected without being closed"]) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "assert_" r = .ok g14 { r with rt := rt15 }) →
    (∀ ctx, om.getAttr ctx (arg0) "closed" (rt15) = .ok a17 rt16) →
    (methodParts (g14) (rt16) = .ok none (rt16)) →
    (isFunction (g14) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g14) (withSelf (.null) [a17, .str "Iterator garbage collected without being closed"]) [] (rt16) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___wp : w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___spec := by
  unfold w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_check_status_code : Code :=
{
  name := "check_status"
  qualname := "check_status"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Status", .str "Status codes must be three characters: %r", .str "Status code is invalid: %r", .str " ", .str "The status string (%r) should be a three-digit integer followed by a single space and a status explanation"]
  names := #["check_string_type", "split", "assert_", "len", "int", "warnings", "warn", "WSGIWarning"]
  localsplusnames := #["status", "status_code", "status_int"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 3 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 100 }, { op := .COMPARE_OP, arg := 172 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 4 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 3 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .COMPARE_OP, arg := 119 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_CONST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_check_status_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_check_status_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "check_string_type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w14g_Lib_wsgiref_validate_py_check_status_wp : w14g_Lib_wsgiref_validate_py_check_status_spec := by
  unfold w14g_Lib_wsgiref_validate_py_check_status_spec
  intros
  bytecode_wp

def w14g_Lib_wsgiref_validate_py_check_exc_info_code : Code :=
{
  name := "check_exc_info"
  qualname := "check_exc_info"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.none, .str "exc_info (", .str ") is not a tuple: "]
  names := #["assert_", "type", "tuple"]
  localsplusnames := #["exc_info"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .IS_OP, arg := 0 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_check_exc_info_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_check_exc_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 arg0 g7 call9 call13 : Val) (cv5 cv11 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_check_exc_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (.bool (((if pyIs (rt2) (arg0) (.none) then 1 else 0) ^^^ 0) != 0)) (rt2) = .ok true rt4) →
    (∀ ctx, om.repr ctx (arg0) (rt4) = .ok (.str cv5) rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "type" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) [arg0]) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.repr ctx (call9) (rt10) = .ok (.str cv11) rt12) →
    (methodParts (g1) (rt12) = .ok none (rt12)) →
    (isFunction (g1) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.bool (((if pyIs (rt2) (arg0) (.none) then 1 else 0) ^^^ 0) != 0), .str (String.join (([Val.str "exc_info (", Val.str cv5, Val.str ") is not a tuple: ", Val.str cv11] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 rt16 rt18 rt20 : Rt) (g1 arg0 g5 call7 g9 g13 call15 call19 : Val) (cv11 cv17 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_check_exc_info_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.isTrue ctx (.bool (((if pyIs (rt2) (arg0) (.none) then 1 else 0) ^^^ 0) != 0)) (rt2) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "type" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [arg0]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "tuple" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.repr ctx (arg0) (rt10) = .ok (.str cv11) rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "type" r = .ok g13 { r with rt := rt14 }) →
    (methodParts (g13) (rt14) = .ok none (rt14)) →
    (isFunction (g13) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [arg0]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.repr ctx (call15) (rt16) = .ok (.str cv17) rt18) →
    (methodParts (g1) (rt18) = .ok none (rt18)) →
    (isFunction (g1) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.bool (((if pyIs (rt10) (call7) (g9) then 1 else 0) ^^^ 0) != 0), .str (String.join (([Val.str "exc_info (", Val.str cv11, Val.str ") is not a tuple: ", Val.str cv17] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 31) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_check_exc_info_wp : w14g_Lib_wsgiref_validate_py_check_exc_info_spec := by
  unfold w14g_Lib_wsgiref_validate_py_check_exc_info_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_wsgiref_validate_py_check_iterator_code : Code :=
{
  name := "check_iterator"
  qualname := "check_iterator"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "You should not return a string as your application iterator, instead return a single-item list containing a bytestring."]
  names := #["assert_", "isinstance", "str", "bytes"]
  localsplusnames := #["iterator"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNARY_NOT, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_wsgiref_validate_py_check_iterator_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_check_iterator_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 rt12 rt14 : Rt) (g1 g3 arg0 g5 g7 call9 call13 : Val) (tb11 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_wsgiref_validate_py_check_iterator_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "assert_" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "isinstance" r = .ok g3 { r with rt := rt4 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "str" r = .ok g5 { r with rt := rt6 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "bytes" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g3) ({ rt8 with heap := (rt8).heap.push (.tuple [g5, g7].toArray) }) = .ok none ({ rt8 with heap := (rt8).heap.push (.tuple [g5, g7].toArray) })) →
    (isFunction (g3) ({ rt8 with heap := (rt8).heap.push (.tuple [g5, g7].toArray) }) = .ok false ({ rt8 with heap := (rt8).heap.push (.tuple [g5, g7].toArray) })) →
    (∀ ctx, om.call ctx (g3) (withSelf (.null) [arg0, .ref (rt8).heap.size]) [] ({ rt8 with heap := (rt8).heap.push (.tuple [g5, g7].toArray) }) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call9) (rt10) = .ok tb11 rt12) →
    (methodParts (g1) (rt12) = .ok none (rt12)) →
    (isFunction (g1) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.bool (!(tb11)), .str "You should not return a string as your application iterator, instead return a single-item list containing a bytestring."]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w14g_Lib_wsgiref_validate_py_check_iterator_wp : w14g_Lib_wsgiref_validate_py_check_iterator_spec := by
  unfold w14g_Lib_wsgiref_validate_py_check_iterator_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_code : Code :=
{
  name := "acceptNode"
  qualname := "NodeFilter.acceptNode"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.none]
  names := #["NotImplementedError"]
  localsplusnames := #["self", "node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NotImplementedError" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 : Rt) (g1 ev3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NotImplementedError" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, doRaise om ctx (g1) (Val.null) (rt2) = .error (.exc ev3) rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev3)) (excFinalRt P { f with instrPtr := 7 } (ev3) (rt4)))

theorem w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_wp : w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_spec := by
  unfold w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_domreg_py__parse_feature_string_code : Code :=
{
  name := "_parse_feature_string"
  qualname := "_parse_feature_string"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 8
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (0), .str "0123456789", .str "bad feature name: "]
  names := #["split", "len", "ValueError", "append", "tuple"]
  localsplusnames := #["s", "features", "parts", "i", "length", "feature", "version", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 108 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 35 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 7 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST, arg := 7 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 86 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_BACKWARD, arg := 113 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_domreg_py__parse_feature_string_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_domreg_py__parse_feature_string_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (1 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "split" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list [].toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))

theorem w14g_Lib_xml_dom_domreg_py__parse_feature_string_wp : w14g_Lib_xml_dom_domreg_py__parse_feature_string_spec := by
  unfold w14g_Lib_xml_dom_domreg_py__parse_feature_string_spec
  intros
  bytecode_wp

def w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_code : Code :=
{
  name := "isElementContent"
  qualname := "ElementInfo.isElementContent"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.int (0)]
  names := #["_model", "expat", "model", "XML_CTYPE_ANY", "XML_CTYPE_MIXED"]
  localsplusnames := #["self", "type"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 75 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .CONTAINS_OP, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_model" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt11 rt13 rt16 rt17 rt19 rt22 : Rt) (arg0 a2 a6 res7 g9 a12 a14 g15 a18 a20 : Val) (in21 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_model" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_model" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (Val.int 0) (rt5) = .ok res7 rt8) →
    (1 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "expat" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "model" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "XML_CTYPE_ANY" (rt11) = .ok a14 rt13) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt13 → loadGlobal e "expat" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getAttr ctx (g15) "model" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.getAttr ctx (a18) "XML_CTYPE_MIXED" (rt17) = .ok a20 rt19) →
    (∀ ctx, om.contains ctx (.ref (rt19).heap.size) (res7) ({ rt19 with heap := (rt19).heap.push (.tuple [a14, a20].toArray) }) = .ok in21 rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.bool (((if in21 then 1 else 0) ^^^ 1) != 0)) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_model" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_wp : w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_code : Code :=
{
  name := "isEmpty"
  qualname := "ElementInfo.isEmpty"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.int (0)]
  names := #["_model", "expat", "model", "XML_CTYPE_EMPTY"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 47 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 0 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_model" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt10 rt11 rt13 rt16 : Rt) (arg0 a2 a6 res7 g9 a12 a14 cmp15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_model" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_model" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 26 (a6) (Val.int 0) (rt5) = .ok res7 rt8) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt8 → loadGlobal e "expat" r = .ok g9 { r with rt := rt10 }) →
    (∀ ctx, om.getAttr ctx (g9) "model" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "XML_CTYPE_EMPTY" (rt11) = .ok a14 rt13) →
    (∀ ctx, evalCompareOp om ctx 72 (res7) (a14) (rt13) = .ok cmp15 rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 16) f none rt = .ok (cmp15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_model" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.bool false) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_wp : w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_code : Code :=
{
  name := "getParser"
  qualname := "ExpatBuilder.getParser"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Return the parser object, creating a new one if needed."]
  names := #["_parser", "createParser", "intern", "setdefault", "_intern_setdefault", "buffer_text", "ordered_attributes", "specified_attributes", "install"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 137 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 : Rt) (arg0 a2 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt4) = .ok a6 rt5) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (a6) { rt5 with pyRecursionRemaining := (rt5).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt9 rt10 rt11 rt13 rt15 rt17 rt18 rt20 rt21 rt23 rt24 rt26 rt27 rt30 rt33 rt34 : Rt) (arg0 a2 m6 self7 call8 a12 a14 a16 a19 a22 a25 m28 self29 a31 call32 a35 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ ctx, om.getMethod ctx (arg0) "createParser" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_parser" (call8) (rt9) = .ok () rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.getAttr ctx (a12) "intern" (rt11) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "setdefault" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.setAttr ctx (arg0) "_intern_setdefault" (a16) (rt15) = .ok () rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.setAttr ctx (a19) "buffer_text" (.bool true) (rt18) = .ok () rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.setAttr ctx (a22) "ordered_attributes" (.bool true) (rt21) = .ok () rt23) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt23) = .ok a25 rt24) →
    (∀ ctx, om.setAttr ctx (a25) "specified_attributes" (.bool true) (rt24) = .ok () rt26) →
    (∀ ctx, om.getMethod ctx (arg0) "install" (rt26) = .ok (m28, self29) rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt27) = .ok a31 rt30) →
    (methodParts (m28) (rt30) = .ok none (rt30)) →
    (isFunction (m28) (rt30) = .ok false (rt30)) →
    (∀ ctx, om.call ctx (m28) (withSelf (self29) [a31]) [] (rt30) = .ok call32 rt33) →
    (rt33.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt33) = .ok a35 rt34) →
    ∀ fuel : Nat, evalFrame P om (fuel + 39) f none rt = .ok (a35) { rt34 with pyRecursionRemaining := (rt34).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_code : Code :=
{
  name := "reset"
  qualname := "ExpatBuilder.reset"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Free all data structures used during DOM construction."]
  names := #["theDOMImplementation", "createDocument", "EMPTY_NAMESPACE", "document", "curNode", "_elem_info", "_cdata"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "theDOMImplementation" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt11 rt13 rt14 rt16 rt18 rt19 : Rt) (g1 m4 self5 g6 call8 arg0 a12 a15 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "theDOMImplementation" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "createDocument" (rt2) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "EMPTY_NAMESPACE" r = .ok g6 { r with rt := rt7 }) →
    (methodParts (m4) (rt7) = .ok none (rt7)) →
    (isFunction (m4) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [g6, .none, .none]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "document" (call8) (rt9) = .ok () rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "curNode" (a12) (rt11) = .ok () rt13) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.getAttr ctx (a15) "_elem_info" (rt14) = .ok a17 rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "_elem_info" (a17) (rt16) = .ok () rt18) →
    (∀ ctx, om.setAttr ctx (arg0) "_cdata" (.bool false) (rt18) = .ok () rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code : Code :=
{
  name := "install"
  qualname := "ExpatBuilder.install"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Install the callbacks needed to build the DOM into the parser."]
  names := #["start_doctype_decl_handler", "StartDoctypeDeclHandler", "first_element_handler", "StartElementHandler", "end_element_handler", "EndElementHandler", "pi_handler", "ProcessingInstructionHandler", "_options", "entities", "entity_decl_handler", "EntityDeclHandler", "notation_decl_handler", "NotationDeclHandler", "comments", "comment_handler", "CommentHandler", "cdata_sections", "start_cdata_section_handler", "StartCdataSectionHandler", "end_cdata_section_handler", "EndCdataSectionHandler", "character_data_handler_cdata", "CharacterDataHandler", "character_data_handler", "external_entity_ref_handler", "ExternalEntityRefHandler", "xml_decl_handler", "XmlDeclHandler", "element_decl_handler", "ElementDeclHandler", "attlist_decl_handler", "AttlistDeclHandler"]
  localsplusnames := #["self", "parser"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 53 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 40 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 44 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 17 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 48 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 50 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 54 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 62 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .STORE_ATTR, arg := 32 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt25 rt27 rt30 rt31 rt33 rt34 rt36 rt39 rt40 rt42 rt43 rt45 rt46 rt48 rt49 rt51 rt52 rt54 rt55 rt57 rt58 rt60 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a26 a28 a32 a35 a37 a41 a44 a47 a50 a53 a56 a59 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "entity_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "EntityDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a23) (rt22) = .ok () rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (a26) "comments" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok true rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "comment_handler" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.setAttr ctx (arg1) "CommentHandler" (a32) (rt31) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (a35) "cdata_sections" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.isTrue ctx (a37) (rt36) = .ok true rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "start_cdata_section_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "StartCdataSectionHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "end_cdata_section_handler" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "EndCdataSectionHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler_cdata" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a47) (rt46) = .ok () rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a50) (rt49) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a53) (rt52) = .ok () rt54) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt54) = .ok a56 rt55) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a56) (rt55) = .ok () rt57) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt57) = .ok a59 rt58) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a59) (rt58) = .ok () rt60) →
    ∀ fuel : Nat, evalFrame P om (fuel + 79) f none rt = .ok (.none) { rt60 with pyRecursionRemaining := (rt60).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt25 rt27 rt30 rt31 rt33 rt34 rt36 rt39 rt40 rt42 rt43 rt45 rt46 rt48 rt49 rt51 rt52 rt54 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a26 a28 a32 a35 a37 a41 a44 a47 a50 a53 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "entity_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "EntityDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a23) (rt22) = .ok () rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (a26) "comments" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok true rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "comment_handler" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.setAttr ctx (arg1) "CommentHandler" (a32) (rt31) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (a35) "cdata_sections" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.isTrue ctx (a37) (rt36) = .ok false rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a47) (rt46) = .ok () rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a50) (rt49) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a53) (rt52) = .ok () rt54) →
    ∀ fuel : Nat, evalFrame P om (fuel + 69) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt25 rt27 rt30 rt31 rt33 rt36 rt37 rt39 rt40 rt42 rt43 rt45 rt46 rt48 rt49 rt51 rt52 rt54 rt55 rt57 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a26 a28 a32 a34 a38 a41 a44 a47 a50 a53 a56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "entity_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "EntityDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a23) (rt22) = .ok () rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (a26) "comments" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok false rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (a32) "cdata_sections" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.isTrue ctx (a34) (rt33) = .ok true rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "start_cdata_section_handler" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (arg1) "StartCdataSectionHandler" (a38) (rt37) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "end_cdata_section_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "EndCdataSectionHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler_cdata" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a47) (rt46) = .ok () rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a50) (rt49) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a53) (rt52) = .ok () rt54) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt54) = .ok a56 rt55) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a56) (rt55) = .ok () rt57) →
    ∀ fuel : Nat, evalFrame P om (fuel + 74) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt25 rt27 rt30 rt31 rt33 rt36 rt37 rt39 rt40 rt42 rt43 rt45 rt46 rt48 rt49 rt51 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a26 a28 a32 a34 a38 a41 a44 a47 a50 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok true rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "entity_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "EntityDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a23) (rt22) = .ok () rt24) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt24) = .ok a26 rt25) →
    (∀ ctx, om.getAttr ctx (a26) "comments" (rt25) = .ok a28 rt27) →
    (∀ ctx, om.isTrue ctx (a28) (rt27) = .ok false rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (a32) "cdata_sections" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.isTrue ctx (a34) (rt33) = .ok false rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a38) (rt37) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a47) (rt46) = .ok () rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a50) (rt49) = .ok () rt51) →
    ∀ fuel : Nat, evalFrame P om (fuel + 64) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt27 rt28 rt30 rt31 rt33 rt36 rt37 rt39 rt40 rt42 rt43 rt45 rt46 rt48 rt49 rt51 rt52 rt54 rt55 rt57 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a25 a29 a32 a34 a38 a41 a44 a47 a50 a53 a56 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getAttr ctx (a23) "comments" (rt22) = .ok a25 rt24) →
    (∀ ctx, om.isTrue ctx (a25) (rt24) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "comment_handler" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.setAttr ctx (arg1) "CommentHandler" (a29) (rt28) = .ok () rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (a32) "cdata_sections" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.isTrue ctx (a34) (rt33) = .ok true rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "start_cdata_section_handler" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (arg1) "StartCdataSectionHandler" (a38) (rt37) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "end_cdata_section_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "EndCdataSectionHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler_cdata" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a47) (rt46) = .ok () rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a50) (rt49) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a53) (rt52) = .ok () rt54) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt54) = .ok a56 rt55) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a56) (rt55) = .ok () rt57) →
    ∀ fuel : Nat, evalFrame P om (fuel + 74) f none rt = .ok (.none) { rt57 with pyRecursionRemaining := (rt57).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt27 rt28 rt30 rt31 rt33 rt36 rt37 rt39 rt40 rt42 rt43 rt45 rt46 rt48 rt49 rt51 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a25 a29 a32 a34 a38 a41 a44 a47 a50 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getAttr ctx (a23) "comments" (rt22) = .ok a25 rt24) →
    (∀ ctx, om.isTrue ctx (a25) (rt24) = .ok true rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "comment_handler" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.setAttr ctx (arg1) "CommentHandler" (a29) (rt28) = .ok () rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.getAttr ctx (a32) "cdata_sections" (rt31) = .ok a34 rt33) →
    (∀ ctx, om.isTrue ctx (a34) (rt33) = .ok false rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a38) (rt37) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a47) (rt46) = .ok () rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a50) (rt49) = .ok () rt51) →
    ∀ fuel : Nat, evalFrame P om (fuel + 64) f none rt = .ok (.none) { rt51 with pyRecursionRemaining := (rt51).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt27 rt28 rt30 rt33 rt34 rt36 rt37 rt39 rt40 rt42 rt43 rt45 rt46 rt48 rt49 rt51 rt52 rt54 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a25 a29 a31 a35 a38 a41 a44 a47 a50 a53 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getAttr ctx (a23) "comments" (rt22) = .ok a25 rt24) →
    (∀ ctx, om.isTrue ctx (a25) (rt24) = .ok false rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (a29) "cdata_sections" (rt28) = .ok a31 rt30) →
    (∀ ctx, om.isTrue ctx (a31) (rt30) = .ok true rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "start_cdata_section_handler" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.setAttr ctx (arg1) "StartCdataSectionHandler" (a35) (rt34) = .ok () rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "end_cdata_section_handler" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (arg1) "EndCdataSectionHandler" (a38) (rt37) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler_cdata" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a47) (rt46) = .ok () rt48) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt48) = .ok a50 rt49) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a50) (rt49) = .ok () rt51) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt51) = .ok a53 rt52) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a53) (rt52) = .ok () rt54) →
    ∀ fuel : Nat, evalFrame P om (fuel + 69) f none rt = .ok (.none) { rt54 with pyRecursionRemaining := (rt54).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt4 rt6 rt7 rt9 rt10 rt12 rt13 rt15 rt18 rt19 rt21 rt22 rt24 rt27 rt28 rt30 rt33 rt34 rt36 rt37 rt39 rt40 rt42 rt43 rt45 rt46 rt48 : Rt) (arg0 a2 arg1 a5 a8 a11 a14 a16 a20 a23 a25 a29 a31 a35 a38 a41 a44 a47 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "start_doctype_decl_handler" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.setAttr ctx (arg1) "StartDoctypeDeclHandler" (a2) (rt1) = .ok () rt3) →
    (∀ ctx, om.getAttr ctx (arg0) "first_element_handler" (rt3) = .ok a5 rt4) →
    (∀ ctx, om.setAttr ctx (arg1) "StartElementHandler" (a5) (rt4) = .ok () rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "end_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.setAttr ctx (arg1) "EndElementHandler" (a8) (rt7) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (arg1) "ProcessingInstructionHandler" (a11) (rt10) = .ok () rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getAttr ctx (a14) "entities" (rt13) = .ok a16 rt15) →
    (∀ ctx, om.isTrue ctx (a16) (rt15) = .ok false rt18) →
    (∀ ctx, om.getAttr ctx (arg0) "notation_decl_handler" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (arg1) "NotationDeclHandler" (a20) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.getAttr ctx (a23) "comments" (rt22) = .ok a25 rt24) →
    (∀ ctx, om.isTrue ctx (a25) (rt24) = .ok false rt27) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.getAttr ctx (a29) "cdata_sections" (rt28) = .ok a31 rt30) →
    (∀ ctx, om.isTrue ctx (a31) (rt30) = .ok false rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "character_data_handler" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.setAttr ctx (arg1) "CharacterDataHandler" (a35) (rt34) = .ok () rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "external_entity_ref_handler" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (arg1) "ExternalEntityRefHandler" (a38) (rt37) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "xml_decl_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.setAttr ctx (arg1) "XmlDeclHandler" (a41) (rt40) = .ok () rt42) →
    (∀ ctx, om.getAttr ctx (arg0) "element_decl_handler" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.setAttr ctx (arg1) "ElementDeclHandler" (a44) (rt43) = .ok () rt45) →
    (∀ ctx, om.getAttr ctx (arg0) "attlist_decl_handler" (rt45) = .ok a47 rt46) →
    (∀ ctx, om.setAttr ctx (arg1) "AttlistDeclHandler" (a47) (rt46) = .ok () rt48) →
    ∀ fuel : Nat, evalFrame P om (fuel + 59) f none rt = .ok (.none) { rt48 with pyRecursionRemaining := (rt48).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_code : Code :=
{
  name := "parseString"
  qualname := "ExpatBuilder.parseString"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "Parse a document from a string, returning the document node."]
  names := #["getParser", "Parse", "_setup_subset", "ParseEscape", "document", "reset", "_parser"]
  localsplusnames := #["self", "string", "parser", "doc"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .NOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .RETURN_VALUE, arg := 0 }, { op := .PUSH_EXC_INFO, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CHECK_EXC_MATCH, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .POP_EXCEPT, arg := 0 }, { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := 50 }, { op := .RERAISE, arg := 0 }, { op := .COPY, arg := 3 }, { op := .POP_EXCEPT, arg := 0 }, { op := .RERAISE, arg := 1 }]
  exceptiontable := #[147, 35, 65, 27, 0, 193, 27, 11, 65, 41, 3, 193, 40, 1, 65, 41, 3]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getMethod ctx (arg0) "getParser" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 rt11 rt15 rt16 rt18 rt22 rt23 : Rt) (arg0 m2 self3 call4 m7 self8 arg1 call9 m12 self13 call14 a17 m19 self20 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getMethod ctx (arg0) "getParser" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) []) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call4) "Parse" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [arg1, .bool true]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (arg0) "_setup_subset" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt15) = .ok a17 rt16) →
    (3 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "reset" (rt16) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) []) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "_parser" (.none) (rt22) = .ok () rt23) →
    ∀ fuel : Nat, evalFrame P om (fuel + 30) f none rt = .ok (a17) { rt23 with pyRecursionRemaining := (rt23).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_code : Code :=
{
  name := "_setup_subset"
  qualname := "ExpatBuilder._setup_subset"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Load the internal subset if there might be one."]
  names := #["document", "doctype", "InternalSubsetExtractor", "parseString", "getSubset", "internalSubset"]
  localsplusnames := #["self", "buffer", "extractor", "subset"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 72 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt10 rt11 rt15 rt16 rt20 rt21 rt23 rt25 : Rt) (arg0 a2 a4 g7 call9 m12 self13 arg1 call14 m17 self18 call19 a22 a24 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "doctype" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "InternalSubsetExtractor" r = .ok g7 { r with rt := rt8 }) →
    (methodParts (g7) (rt8) = .ok none (rt8)) →
    (isFunction (g7) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (g7) (withSelf (.null) []) [] (rt8) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (call9) "parseString" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (call9) "getSubset" (rt15) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) []) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.getAttr ctx (a22) "doctype" (rt21) = .ok a24 rt23) →
    (∀ ctx, om.setAttr ctx (a24) "internalSubset" (call19) (rt23) = .ok () rt25) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt25 with pyRecursionRemaining := (rt25).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "doctype" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_code : Code :=
{
  name := "start_doctype_decl_handler"
  qualname := "ExpatBuilder.start_doctype_decl_handler"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.none]
  names := #["document", "implementation", "createDocumentType", "ownerDocument", "_append_child", "doctype", "_filter", "acceptNode", "FILTER_REJECT", "childNodes", "_parser", "EntityDeclHandler", "NotationDeclHandler", "entities", "_seq", "notations", "CommentHandler", "ProcessingInstructionHandler", "end_doctype_decl_handler", "EndDoctypeDeclHandler"]
  localsplusnames := #["self", "doctypeName", "systemId", "publicId", "has_internal_subset", "doctype"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 80 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 113 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 77 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 102 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .POP_JUMP_IF_NONE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .LOAD_ATTR, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt22 rt25 rt27 : Rt) (arg0 a2 a4 m6 self7 arg1 arg3 arg2 call8 a11 g13 a16 call17 a20 a23 arg4 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "implementation" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "createDocumentType" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1, arg3, arg2]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (call8) "ownerDocument" (a11) (rt10) = .ok () rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_append_child" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt14) = .ok a16 rt15) →
    (methodParts (g13) (rt15) = .ok none (rt15)) →
    (isFunction (g13) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [a16, call8]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (a20) "doctype" (call8) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    (∀ ctx, om.isTrue ctx (arg4) (rt25) = .ok false rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt22 rt25 rt27 rt28 rt30 rt31 rt33 rt34 rt36 rt38 : Rt) (arg0 a2 a4 m6 self7 arg1 arg3 arg2 call8 a11 g13 a16 call17 a20 a23 arg4 a29 a32 a35 a37 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "implementation" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "createDocumentType" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1, arg3, arg2]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (call8) "ownerDocument" (a11) (rt10) = .ok () rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_append_child" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt14) = .ok a16 rt15) →
    (methodParts (g13) (rt15) = .ok none (rt15)) →
    (isFunction (g13) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [a16, call8]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (a20) "doctype" (call8) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    (∀ ctx, om.isTrue ctx (arg4) (rt25) = .ok true rt27) →
    (call8 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt27) = .ok a29 rt28) →
    (∀ ctx, om.setAttr ctx (a29) "CommentHandler" (.none) (rt28) = .ok () rt30) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt30) = .ok a32 rt31) →
    (∀ ctx, om.setAttr ctx (a32) "ProcessingInstructionHandler" (.none) (rt31) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "end_doctype_decl_handler" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.setAttr ctx (a37) "EndDoctypeDeclHandler" (a35) (rt36) = .ok () rt38) →
    ∀ fuel : Nat, evalFrame P om (fuel + 48) f none rt = .ok (.none) { rt38 with pyRecursionRemaining := (rt38).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt10 rt12 rt14 rt15 rt18 rt19 rt21 rt22 rt25 rt27 rt28 rt30 rt31 rt33 rt34 rt36 rt37 rt39 rt40 rt42 rt44 : Rt) (arg0 a2 a4 m6 self7 arg1 arg3 arg2 call8 a11 g13 a16 call17 a20 a23 arg4 a29 a32 a35 a38 a41 a43 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_code) →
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
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "implementation" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (a4) "createDocumentType" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1, arg3, arg2]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.setAttr ctx (call8) "ownerDocument" (a11) (rt10) = .ok () rt12) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt12 → loadGlobal e "_append_child" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt14) = .ok a16 rt15) →
    (methodParts (g13) (rt15) = .ok none (rt15)) →
    (isFunction (g13) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (g13) (withSelf (.null) [a16, call8]) [] (rt15) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt18) = .ok a20 rt19) →
    (∀ ctx, om.setAttr ctx (a20) "doctype" (call8) (rt19) = .ok () rt21) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt21) = .ok a23 rt22) →
    (∀ ctx, om.isTrue ctx (a23) (rt22) = .ok false rt25) →
    (∀ ctx, om.isTrue ctx (arg4) (rt25) = .ok true rt27) →
    (call8 ≠ .none) →
    (∀ ctx, om.getAttr ctx (call8) "entities" ({ rt27 with heap := (rt27).heap.push (.list [].toArray) }) = .ok a29 rt28) →
    (∀ ctx, om.setAttr ctx (a29) "_seq" (.ref (rt27).heap.size) (rt28) = .ok () rt30) →
    (∀ ctx, om.getAttr ctx (call8) "notations" ({ rt30 with heap := (rt30).heap.push (.list [].toArray) }) = .ok a32 rt31) →
    (∀ ctx, om.setAttr ctx (a32) "_seq" (.ref (rt30).heap.size) (rt31) = .ok () rt33) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt33) = .ok a35 rt34) →
    (∀ ctx, om.setAttr ctx (a35) "CommentHandler" (.none) (rt34) = .ok () rt36) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt36) = .ok a38 rt37) →
    (∀ ctx, om.setAttr ctx (a38) "ProcessingInstructionHandler" (.none) (rt37) = .ok () rt39) →
    (∀ ctx, om.getAttr ctx (arg0) "end_doctype_decl_handler" (rt39) = .ok a41 rt40) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt40) = .ok a43 rt42) →
    (∀ ctx, om.setAttr ctx (a43) "EndDoctypeDeclHandler" (a41) (rt42) = .ok () rt44) →
    ∀ fuel : Nat, evalFrame P om (fuel + 57) f none rt = .ok (.none) { rt44 with pyRecursionRemaining := (rt44).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code : Code :=
{
  name := "end_doctype_decl_handler"
  qualname := "ExpatBuilder.end_doctype_decl_handler"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.none]
  names := #["_options", "comments", "comment_handler", "_parser", "CommentHandler", "pi_handler", "ProcessingInstructionHandler", "_elem_info", "_filter", "id", "_finish_end_element"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 28 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 34 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt11 rt12 rt14 rt16 rt17 rt20 : Rt) (arg0 a2 a4 a8 a10 a13 a15 a18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "comments" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "comment_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (a10) "CommentHandler" (a8) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.setAttr ctx (a15) "ProcessingInstructionHandler" (a13) (rt14) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok true rt20) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt11 rt12 rt15 : Rt) (arg0 a2 a4 a8 a10 a13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "comments" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (a10) "ProcessingInstructionHandler" (a8) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok true rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt11 rt12 rt14 rt16 rt17 rt20 rt21 rt24 : Rt) (arg0 a2 a4 a8 a10 a13 a15 a18 a22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "comments" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "comment_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (a10) "CommentHandler" (a8) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.setAttr ctx (a15) "ProcessingInstructionHandler" (a13) (rt14) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok true rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt11 rt12 rt14 rt16 rt17 rt20 rt21 rt24 rt26 rt27 : Rt) (arg0 a2 a4 a8 a10 a13 a15 a18 a22 g25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "comments" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "comment_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (a10) "CommentHandler" (a8) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.setAttr ctx (a15) "ProcessingInstructionHandler" (a13) (rt14) = .ok () rt16) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt16) = .ok a18 rt17) →
    (∀ ctx, om.isTrue ctx (a18) (rt17) = .ok false rt20) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt24 → loadGlobal e "id" r = .ok g25 { r with rt := rt26 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_finish_end_element" (g25) (rt26) = .ok () rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt27 with pyRecursionRemaining := (rt27).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt11 rt12 rt15 rt16 rt19 : Rt) (arg0 a2 a4 a8 a10 a13 a17 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "comments" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (a10) "ProcessingInstructionHandler" (a8) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok false rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok true rt19) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt11 rt12 rt15 rt16 rt19 rt21 rt22 : Rt) (arg0 a2 a4 a8 a10 a13 a17 g20 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_options" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "comments" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "pi_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getAttr ctx (arg0) "_parser" (rt7) = .ok a10 rt9) →
    (∀ ctx, om.setAttr ctx (a10) "ProcessingInstructionHandler" (a8) (rt9) = .ok () rt11) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt11) = .ok a13 rt12) →
    (∀ ctx, om.isTrue ctx (a13) (rt12) = .ok false rt15) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.isTrue ctx (a17) (rt16) = .ok false rt19) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt19 → loadGlobal e "id" r = .ok g20 { r with rt := rt21 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_finish_end_element" (g20) (rt21) = .ok () rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_code : Code :=
{
  name := "pi_handler"
  qualname := "ExpatBuilder.pi_handler"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["document", "createProcessingInstruction", "_append_child", "curNode", "_filter", "acceptNode", "FILTER_REJECT", "removeChild"]
  localsplusnames := #["self", "target", "data", "node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 68 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt10 rt13 rt14 rt17 : Rt) (arg0 a2 m4 self5 arg1 arg2 call6 g8 a11 call12 a15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "createProcessingInstruction" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg2]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_append_child" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" (rt9) = .ok a11 rt10) →
    (methodParts (g8) (rt10) = .ok none (rt10)) →
    (isFunction (g8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [a11, call6]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.isTrue ctx (a15) (rt14) = .ok false rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_code : Code :=
{
  name := "character_data_handler_cdata"
  qualname := "ExpatBuilder.character_data_handler_cdata"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (1)]
  names := #["curNode", "childNodes", "_cdata", "_cdata_continue", "nodeType", "CDATA_SECTION_NODE", "appendData", "document", "createCDATASection", "TEXT_NODE", "data", "minidom", "Text", "ownerDocument", "_append_child"]
  localsplusnames := #["self", "data", "childNodes", "node", "value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 108 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 17 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_COMMON_CONSTANT, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 116 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 65 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 37 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 24 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .STORE_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .STORE_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 29 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt9 rt12 rt13 rt15 rt19 rt20 rt22 rt23 rt26 : Rt) (arg0 a2 a4 a6 a10 a14 m16 self17 arg1 call18 g21 a24 call25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "childNodes" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cdata" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_cdata_continue" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.isTrue ctx (a10) (rt9) = .ok false rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.getMethod ctx (a14) "createCDATASection" (rt13) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (arg0) "_cdata_continue" (.bool true) (rt19) = .ok () rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_append_child" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" (rt22) = .ok a24 rt23) →
    (methodParts (g21) (rt23) = .ok none (rt23)) →
    (isFunction (g21) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [a24, call18]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 33) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt8 rt10 rt12 rt13 rt16 rt17 rt18 rt20 rt22 rt23 rt26 : Rt) (arg0 a2 a4 a6 g11 a14 call15 arg1 a19 g21 a24 call25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "childNodes" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_cdata" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    (∀ ctx, om.isTrue ctx (a4) (rt8) = .ok false rt10) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt10 → loadGlobal e "minidom" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "Text" (rt12) = .ok a14 rt13) →
    (methodParts (a14) (rt13) = .ok none (rt13)) →
    (isFunction (a14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a14) (withSelf (.null) []) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.setAttr ctx (call15) "data" (arg1) (rt16) = .ok () rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.setAttr ctx (call15) "ownerDocument" (a19) (rt18) = .ok () rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_append_child" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" (rt22) = .ok a24 rt23) →
    (methodParts (g21) (rt23) = .ok none (rt23)) →
    (isFunction (g21) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [a24, call15]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_code : Code :=
{
  name := "character_data_handler"
  qualname := "ExpatBuilder.character_data_handler"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.int (1)]
  names := #["curNode", "childNodes", "nodeType", "TEXT_NODE", "data", "minidom", "Text", "document", "ownerDocument", "_append_child"]
  localsplusnames := #["self", "data", "childNodes", "node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 64 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 36 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .STORE_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 19 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt12 rt13 rt16 rt17 rt18 rt20 rt22 rt23 rt26 : Rt) (arg0 a2 a4 g7 a10 call11 a14 arg1 res15 a19 g21 a24 call25 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "childNodes" (rt1) = .ok a4 rt3) →
    (2 < f.fast.size) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "minidom" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "Text" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) []) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (3 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call11) "data" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.binaryOp ctx 0 (a14) (arg1) (rt13) = .ok res15 rt16) →
    (∀ ctx, om.setAttr ctx (call11) "data" (res15) (rt16) = .ok () rt17) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt17) = .ok a19 rt18) →
    (∀ ctx, om.setAttr ctx (call11) "ownerDocument" (a19) (rt18) = .ok () rt20) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt20 → loadGlobal e "_append_child" r = .ok g21 { r with rt := rt22 }) →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" (rt22) = .ok a24 rt23) →
    (methodParts (g21) (rt23) = .ok none (rt23)) →
    (isFunction (g21) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g21) (withSelf (.null) [a24, call11]) [] (rt23) = .ok call25 rt26) →
    (rt26.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 32) f none rt = .ok (.none) { rt26 with pyRecursionRemaining := (rt26).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_code : Code :=
{
  name := "entity_decl_handler"
  qualname := "ExpatBuilder.entity_decl_handler"
  flags := 134217731
  argcount := 8
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 10
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none]
  names := #["_options", "entities", "document", "_create_entity", "createTextNode", "childNodes", "append", "doctype", "_seq", "_filter", "acceptNode", "FILTER_REJECT"]
  localsplusnames := #["self", "entityName", "is_parameter_entity", "value", "base", "systemId", "publicId", "notationName", "node", "child"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 22 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 87 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .POP_JUMP_IF_NONE, arg := 55 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 9 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .LOAD_ATTR, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 9 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 84 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 8 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 22 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 14 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt2 with pyRecursionRemaining := (rt2).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 : Rt) (arg2 arg0 a4 a6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "entities" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok false rt8) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (.none) { rt8 with pyRecursionRemaining := (rt8).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt9 rt11 rt15 rt16 rt18 rt20 rt22 rt24 rt28 rt29 rt32 : Rt) (arg2 arg0 a4 a6 a10 m12 self13 arg1 arg6 arg5 arg7 call14 arg3 a17 a19 a21 a23 m25 self26 call27 a30 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[5]? = some arg5 →
    f.fast[6]? = some arg6 →
    f.fast[7]? = some arg7 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "entities" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "_create_entity" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1, arg6, arg5, arg7]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (8 < f.fast.size) →
    (arg3 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getAttr ctx (a17) "doctype" (rt16) = .ok a19 rt18) →
    (∀ ctx, om.getAttr ctx (a19) "entities" (rt18) = .ok a21 rt20) →
    (∀ ctx, om.getAttr ctx (a21) "_seq" (rt20) = .ok a23 rt22) →
    (∀ ctx, om.getMethod ctx (a23) "append" (rt22) = .ok (m25, self26) rt24) →
    (methodParts (m25) (rt24) = .ok none (rt24)) →
    (isFunction (m25) (rt24) = .ok false (rt24)) →
    (∀ ctx, om.call ctx (m25) (withSelf (self26) [call14]) [] (rt24) = .ok call27 rt28) →
    (rt28.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt28) = .ok a30 rt29) →
    (∀ ctx, om.isTrue ctx (a30) (rt29) = .ok false rt32) →
    ∀ fuel : Nat, evalFrame P om (fuel + 34) f none rt = .ok (.none) { rt32 with pyRecursionRemaining := (rt32).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt5 rt8 rt9 rt11 rt15 rt16 rt18 rt22 rt23 rt25 rt29 rt30 rt32 rt34 rt36 rt38 rt42 rt43 rt46 : Rt) (arg2 arg0 a4 a6 a10 m12 self13 arg1 arg6 arg5 arg7 call14 arg3 a17 m19 self20 call21 a24 m26 self27 call28 a31 a33 a35 a37 m39 self40 call41 a44 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[5]? = some arg5 →
    f.fast[6]? = some arg6 →
    f.fast[7]? = some arg7 →
    (∀ ctx, om.isTrue ctx (arg2) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getAttr ctx (arg0) "_options" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.getAttr ctx (a4) "entities" (rt3) = .ok a6 rt5) →
    (∀ ctx, om.isTrue ctx (a6) (rt5) = .ok true rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.getMethod ctx (a10) "_create_entity" (rt9) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1, arg6, arg5, arg7]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    (8 < f.fast.size) →
    (arg3 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt15) = .ok a17 rt16) →
    (∀ ctx, om.getMethod ctx (a17) "createTextNode" (rt16) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [arg3]) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    (9 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (call14) "childNodes" (rt22) = .ok a24 rt23) →
    (∀ ctx, om.getMethod ctx (a24) "append" (rt23) = .ok (m26, self27) rt25) →
    (methodParts (m26) (rt25) = .ok none (rt25)) →
    (isFunction (m26) (rt25) = .ok false (rt25)) →
    (∀ ctx, om.call ctx (m26) (withSelf (self27) [call21]) [] (rt25) = .ok call28 rt29) →
    (rt29.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt29) = .ok a31 rt30) →
    (∀ ctx, om.getAttr ctx (a31) "doctype" (rt30) = .ok a33 rt32) →
    (∀ ctx, om.getAttr ctx (a33) "entities" (rt32) = .ok a35 rt34) →
    (∀ ctx, om.getAttr ctx (a35) "_seq" (rt34) = .ok a37 rt36) →
    (∀ ctx, om.getMethod ctx (a37) "append" (rt36) = .ok (m39, self40) rt38) →
    (methodParts (m39) (rt38) = .ok none (rt38)) →
    (isFunction (m39) (rt38) = .ok false (rt38)) →
    (∀ ctx, om.call ctx (m39) (withSelf (self40) [call14]) [] (rt38) = .ok call41 rt42) →
    (rt42.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt42) = .ok a44 rt43) →
    (∀ ctx, om.isTrue ctx (a44) (rt43) = .ok false rt46) →
    ∀ fuel : Nat, evalFrame P om (fuel + 47) f none rt = .ok (.none) { rt46 with pyRecursionRemaining := (rt46).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_code : Code :=
{
  name := "notation_decl_handler"
  qualname := "ExpatBuilder.notation_decl_handler"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.int (1)]
  names := #["document", "_create_notation", "doctype", "notations", "_seq", "append", "_filter", "acceptNode", "FILTER_ACCEPT"]
  localsplusnames := #["self", "notationName", "base", "systemId", "publicId", "node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 20 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 84 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 46 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 11 }, { op := .DELETE_SUBSCR, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt8 rt10 rt12 rt14 rt16 rt20 rt21 rt24 : Rt) (arg0 a2 m4 self5 arg1 arg4 arg3 call6 a9 a11 a13 a15 m17 self18 call19 a22 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "_create_notation" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1, arg4, arg3]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt7) = .ok a9 rt8) →
    (∀ ctx, om.getAttr ctx (a9) "doctype" (rt8) = .ok a11 rt10) →
    (∀ ctx, om.getAttr ctx (a11) "notations" (rt10) = .ok a13 rt12) →
    (∀ ctx, om.getAttr ctx (a13) "_seq" (rt12) = .ok a15 rt14) →
    (∀ ctx, om.getMethod ctx (a15) "append" (rt14) = .ok (m17, self18) rt16) →
    (methodParts (m17) (rt16) = .ok none (rt16)) →
    (isFunction (m17) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (m17) (withSelf (self18) [call6]) [] (rt16) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt20) = .ok a22 rt21) →
    (∀ ctx, om.isTrue ctx (a22) (rt21) = .ok false rt24) →
    ∀ fuel : Nat, evalFrame P om (fuel + 24) f none rt = .ok (.none) { rt24 with pyRecursionRemaining := (rt24).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_code : Code :=
{
  name := "comment_handler"
  qualname := "ExpatBuilder.comment_handler"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["document", "createComment", "_append_child", "curNode", "_filter", "acceptNode", "FILTER_REJECT", "removeChild"]
  localsplusnames := #["self", "data", "node"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 68 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt7 rt9 rt10 rt13 rt14 rt17 : Rt) (arg0 a2 m4 self5 arg1 call6 g8 a11 call12 a15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "document" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getMethod ctx (a2) "createComment" (rt1) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "_append_child" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (arg0) "curNode" (rt9) = .ok a11 rt10) →
    (methodParts (g8) (rt10) = .ok none (rt10)) →
    (isFunction (g8) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g8) (withSelf (.null) [a11, call6]) [] (rt10) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" (rt13) = .ok a15 rt14) →
    (∀ ctx, om.isTrue ctx (a15) (rt14) = .ok false rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_code : Code :=
{
  name := "external_entity_ref_handler"
  qualname := "ExpatBuilder.external_entity_ref_handler"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 1
  consts := #[.int (1)]
  names := #[]
  localsplusnames := #["self", "context", "base", "systemId", "publicId"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .ok (Val.int 1) { { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with pyRecursionRemaining := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).pyRecursionRemaining + 1 }

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_spec
  intros
  bytecode_wp

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_code : Code :=
{
  name := "first_element_handler"
  qualname := "ExpatBuilder.first_element_handler"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["_filter", "_elem_info", "id", "_finish_end_element", "start_element_handler", "getParser", "StartElementHandler"]
  localsplusnames := #["self", "name", "attributes"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NOT_NONE, arg := 30 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt5 rt9 rt10 rt11 rt15 : Rt) (arg0 a2 a4 m6 self7 call8 m12 self13 arg1 arg2 call14 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "start_element_handler" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.getMethod ctx (arg0) "getParser" (rt3) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) []) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (call8) "StartElementHandler" (a4) (rt9) = .ok () rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "start_element_handler" (rt10) = .ok (m12, self13) rt11) →
    (methodParts (m12) (rt11) = .ok none (rt11)) →
    (isFunction (m12) (rt11) = .ok false (rt11)) →
    (∀ ctx, om.call ctx (m12) (withSelf (self13) [arg1, arg2]) [] (rt11) = .ok call14 rt15) →
    (rt15.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 18) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt9 rt13 rt14 rt15 rt19 : Rt) (arg0 a2 a4 a8 m10 self11 call12 m16 self17 arg1 arg2 call18 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok true rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "start_element_handler" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.getMethod ctx (arg0) "getParser" (rt7) = .ok (m10, self11) rt9) →
    (methodParts (m10) (rt9) = .ok none (rt9)) →
    (isFunction (m10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m10) (withSelf (self11) []) [] (rt9) = .ok call12 rt13) →
    (rt13.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (call12) "StartElementHandler" (a8) (rt13) = .ok () rt14) →
    (∀ ctx, om.getMethod ctx (arg0) "start_element_handler" (rt14) = .ok (m16, self17) rt15) →
    (methodParts (m16) (rt15) = .ok none (rt15)) →
    (isFunction (m16) (rt15) = .ok false (rt15)) →
    (∀ ctx, om.call ctx (m16) (withSelf (self17) [arg1, arg2]) [] (rt15) = .ok call18 rt19) →
    (rt19.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt19 with pyRecursionRemaining := (rt19).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt10 rt12 rt16 rt17 rt18 rt22 : Rt) (arg0 a2 a4 g7 a11 m13 self14 call15 m19 self20 arg1 arg2 call21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (∀ ctx, om.getAttr ctx (arg0) "_elem_info" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.isTrue ctx (a4) (rt3) = .ok false rt6) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "id" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.setAttr ctx (arg0) "_finish_end_element" (g7) (rt8) = .ok () rt9) →
    (∀ ctx, om.getAttr ctx (arg0) "start_element_handler" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "getParser" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) []) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (call15) "StartElementHandler" (a11) (rt16) = .ok () rt17) →
    (∀ ctx, om.getMethod ctx (arg0) "start_element_handler" (rt17) = .ok (m19, self20) rt18) →
    (methodParts (m19) (rt18) = .ok none (rt18)) →
    (isFunction (m19) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m19) (withSelf (self20) [arg1, arg2]) [] (rt18) = .ok call21 rt22) →
    (rt22.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_code : Code :=
{
  name := "_finish_start_element"
  qualname := "ExpatBuilder._finish_start_element"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.none]
  names := #["_filter", "document", "documentElement", "startContainer", "FILTER_REJECT", "Rejecter", "FILTER_SKIP", "Skipper", "parentNode", "curNode", "removeChild", "unlink"]
  localsplusnames := #["self", "node", "filt"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 165 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .IS_OP, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 25 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 13 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 15 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .JUMP_FORWARD, arg := 2 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 16 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 21 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_ATTR, arg := 23 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (.none) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt7 : Rt) (arg0 a2 arg1 a6 a8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_filter" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "document" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.getAttr ctx (a6) "documentElement" (rt5) = .ok a8 rt7) →
    (((((if pyIs (rt7) (arg1) (a8) then 1 else 0) ^^^ 0) != 0)) = true) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_wp : w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_spec := by
  unfold w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩

def entries : List Entry := [
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-InputWrapper-read"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["InputWrapper.read"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=a81df3ee0e687628)."
    source := "Lib/wsgiref/validate.py:InputWrapper.read"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_InputWrapper_read_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_InputWrapper_read_wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-InputWrapper-readline"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["InputWrapper.readline"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=c8ab268a15a41699)."
    source := "Lib/wsgiref/validate.py:InputWrapper.readline"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_InputWrapper_readline_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_InputWrapper_readline_wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-InputWrapper-close"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["InputWrapper.close"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=0f1d7148d86d7eac)."
    source := "Lib/wsgiref/validate.py:InputWrapper.close"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_InputWrapper_close_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_InputWrapper_close_wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-ErrorWrapper-write"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["ErrorWrapper.write"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=9fb9f599e9d959cd)."
    source := "Lib/wsgiref/validate.py:ErrorWrapper.write"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_ErrorWrapper_write_wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-ErrorWrapper-close"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["ErrorWrapper.close"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=0f1d7148d86d7eac)."
    source := "Lib/wsgiref/validate.py:ErrorWrapper.close"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_ErrorWrapper_close_wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-WriteWrapper---call--"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["WriteWrapper.__call__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0afce6bdeb251a6e)."
    source := "Lib/wsgiref/validate.py:WriteWrapper.__call__"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_WriteWrapper___call___spec
    thm := some ``w14g_Lib_wsgiref_validate_py_WriteWrapper___call___wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-IteratorWrapper---del--"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["IteratorWrapper.__del__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 3 paths, sha256=892d847385dafddc)."
    source := "Lib/wsgiref/validate.py:IteratorWrapper.__del__"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___spec
    thm := some ``w14g_Lib_wsgiref_validate_py_IteratorWrapper___del___wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-check-status"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["check_status"]
    statement := "Certified bytecode WP with E37 blind external spec (9/16 non-trivial mutants killed, 1 paths, sha256=46c1630fc12f4fac)."
    source := "Lib/wsgiref/validate.py:check_status"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_check_status_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_check_status_wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-check-exc-info"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["check_exc_info"]
    statement := "Certified bytecode WP with E37 blind external spec (3/4 non-trivial mutants killed, 3 paths, sha256=7bb85ca16c7fca71)."
    source := "Lib/wsgiref/validate.py:check_exc_info"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_check_exc_info_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_check_exc_info_wp },
  { id := "bytecode-wp-w14g-Lib-wsgiref-validate-py-check-iterator"
    pyFile := "Lib/wsgiref/validate.py"
    pyFns := ["check_iterator"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0ea7cc63e0ec2243)."
    source := "Lib/wsgiref/validate.py:check_iterator"
    status := .proven
    prop := ``w14g_Lib_wsgiref_validate_py_check_iterator_spec
    thm := some ``w14g_Lib_wsgiref_validate_py_check_iterator_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-NodeFilter-py-NodeFilter-acceptNode"
    pyFile := "Lib/xml/dom/NodeFilter.py"
    pyFns := ["NodeFilter.acceptNode"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=0f70506edc77ca4a)."
    source := "Lib/xml/dom/NodeFilter.py:NodeFilter.acceptNode"
    status := .proven
    prop := ``w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_spec
    thm := some ``w14g_Lib_xml_dom_NodeFilter_py_NodeFilter_acceptNode_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-domreg-py--parse-feature-string"
    pyFile := "Lib/xml/dom/domreg.py"
    pyFns := ["_parse_feature_string"]
    statement := "Certified bytecode WP with E37 blind external spec (13/16 non-trivial mutants killed, 1 paths, sha256=9f5282eeba0c5a5c)."
    source := "Lib/xml/dom/domreg.py:_parse_feature_string"
    status := .proven
    prop := ``w14g_Lib_xml_dom_domreg_py__parse_feature_string_spec
    thm := some ``w14g_Lib_xml_dom_domreg_py__parse_feature_string_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ElementInfo-isElementContent"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ElementInfo.isElementContent"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=6bceba7349854d3d)."
    source := "Lib/xml/dom/expatbuilder.py:ElementInfo.isElementContent"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isElementContent_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ElementInfo-isEmpty"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ElementInfo.isEmpty"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=af3d35d30a546b37)."
    source := "Lib/xml/dom/expatbuilder.py:ElementInfo.isEmpty"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ElementInfo_isEmpty_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-getParser"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.getParser"]
    statement := "Certified bytecode WP with E37 blind external spec (4/4 non-trivial mutants killed, 3 paths, sha256=80e3e9da454b42c4)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.getParser"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_getParser_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-reset"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.reset"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=98d08e09e3a204b5)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.reset"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_reset_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-install"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.install"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 9 paths, sha256=42bf1960bcc2cd0c)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.install"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_install_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-parseString"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.parseString"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=f741a06fd141118e)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.parseString"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_parseString_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder--setup-subset"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder._setup_subset"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=a576ce68102d5cd8)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder._setup_subset"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__setup_subset_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-start-doctype-decl-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.start_doctype_decl_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (4/6 non-trivial mutants killed, 4 paths, sha256=00487d5da4a7d9f7)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.start_doctype_decl_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_start_doctype_decl_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-end-doctype-decl-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.end_doctype_decl_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 7 paths, sha256=312235e3b05f6934)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.end_doctype_decl_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_end_doctype_decl_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-pi-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.pi_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=4af3dc38e9b936e8)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.pi_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_pi_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-character-data-handler-cdata"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.character_data_handler_cdata"]
    statement := "Certified bytecode WP with E37 blind external spec (11/11 non-trivial mutants killed, 3 paths, sha256=42bed716ad8bfad9)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.character_data_handler_cdata"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_cdata_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-character-data-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.character_data_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (6/6 non-trivial mutants killed, 2 paths, sha256=326ba500d9e60ce6)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.character_data_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_character_data_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-entity-decl-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.entity_decl_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (5/7 non-trivial mutants killed, 5 paths, sha256=afebf92f3e996283)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.entity_decl_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_entity_decl_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-notation-decl-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.notation_decl_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=b103a5de8c24cdbb)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.notation_decl_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_notation_decl_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-comment-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.comment_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=517611f8fa2c029c)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.comment_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_comment_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-external-entity-ref-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.external_entity_ref_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 1 paths, sha256=667312aec1e33603)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.external_entity_ref_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_external_entity_ref_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder-first-element-handler"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder.first_element_handler"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 4 paths, sha256=dfc5712cdaed5f0a)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder.first_element_handler"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder_first_element_handler_wp },
  { id := "bytecode-wp-w14g-Lib-xml-dom-expatbuilder-py-ExpatBuilder--finish-start-element"
    pyFile := "Lib/xml/dom/expatbuilder.py"
    pyFns := ["ExpatBuilder._finish_start_element"]
    statement := "Certified bytecode WP with E37 blind external spec (7/7 non-trivial mutants killed, 3 paths, sha256=00a85e1c9175ded1)."
    source := "Lib/xml/dom/expatbuilder.py:ExpatBuilder._finish_start_element"
    status := .proven
    prop := ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_spec
    thm := some ``w14g_Lib_xml_dom_expatbuilder_py_ExpatBuilder__finish_start_element_wp }
]

end PyLean.Bytecode.Wave14g
